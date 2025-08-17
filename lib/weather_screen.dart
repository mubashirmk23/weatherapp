import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_wheather_app/additionalinfoiten.dart';
import 'package:flutter_wheather_app/hourly_forrcast.dart';
import 'package:flutter_wheather_app/secrets.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

class WeatherScreen extends StatefulWidget {

  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}
class _WeatherScreenState extends State<WeatherScreen> {
    
  Future getCurrentWeather()async{
    
    try{
    String cityname= "London";
    final res= await
    http.get(Uri.parse("http://api.openweathermap.org/data/2.5/forecast?q=$cityname,&APPID=$openweatherApikey")
    );
     
   final data= jsonDecode(res.body); 
    
    if (data['cod']!= '200'){
      throw  "An unexpected error occurred";
    }
    return data;
    //data['list'][0]['main']['temp'];
    
    

    }catch (e){
      throw e.toString();
    }
   
  }
  @override
  Widget build(BuildContext context) {
  
    return Scaffold(
      appBar: AppBar(
        title: Text('Weather App',
        style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
         IconButton(onPressed: (){
          setState(() {
            getCurrentWeather();
          });
         }, 
         icon:const Icon (Icons.refresh))
        ],
      ),
      body: FutureBuilder(
        future:getCurrentWeather(),
        builder: (context,snapshot) {
     
          if(snapshot.connectionState== ConnectionState.waiting){
            return const Center(child: CircularProgressIndicator.adaptive());
          }
          if (snapshot.hasError){
            return  Center(child: Text(snapshot.error.toString())); 
          }
          final data=snapshot.data!;
          final currentWeatherData= data ['list'][0];
           final currentWeatherTemp = currentWeatherData['main']['temp'];
          final currentSky = currentWeatherData['weather'][0]['main'];
          final currentPressure = currentWeatherData['main']['pressure'];
           final currentWindSpeed = currentWeatherData['wind']['speed'];
            final currentHumidity = currentWeatherData['main']['humidity'];



          return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //main card
              SizedBox(
                width: double.infinity,
                child: Card(
                  elevation: 10,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)
                  ),
                  
                  child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10,sigmaY: 10),
                      child: Padding(
                        padding:  EdgeInsets.all(16.0),
                        child: Column(
                          children: [
                            Text('$currentWeatherTemp K',style: TextStyle(fontSize: 32,fontWeight: FontWeight.bold),),
                            const SizedBox(height: 16,),
                           Icon(currentSky == "Clouds" || currentSky == "Rain" 
                           ? Icons.cloud 
                           : Icons.wb_sunny, size: 64),

                                 const   SizedBox(height: 16,),
                            Text(currentSky,style: TextStyle(fontSize: 20),)
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
             const SizedBox(height: 20),
             const Text('Hourly Forecast',style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),),
             SizedBox(height: 8,),
            SizedBox(
              height: 130,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 5,
                itemBuilder: (context,index){
                  
                  final hourlyforcast=data['list'][index + 1];
                  final hourlysky=data['list'][index + 1]['weather'][0]['main'];
                  final hourlyTemp=hourlyforcast['main']['temp'].toString();
                  final time = DateTime.parse(hourlyforcast['dt_txt']);
              
                return HourlyForCaseItem(
                   icon:hourlysky==  'Clouds'||hourlysky=="Rain"? Icons.cloud:Icons.sunny,
                  temprature: hourlyTemp,
                   time: DateFormat.j().format(time));
              }),
            ),
                 
               SizedBox(height: 20),
               const Text("Additional Information",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),
               ),
               const SizedBox(height: 8,),
               Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                 children: [
                  AdditionalinfoItem(
                    icon: Icons.water_drop,
                    label: "Humidity",
                    value: currentHumidity.toString(),
                  ),
                   AdditionalinfoItem(
                    icon: Icons.air,
                    label: "Wind Speed",
                    value: currentWindSpeed.toString(),
                   ),
                    AdditionalinfoItem(
                      icon: Icons.beach_access,
                    label: "Pressure",
                    value: currentPressure.toString(),
                    ),
                 ],
               )
        
             
            ],
          ),
        );
        },
      ),
    );
  }
}
