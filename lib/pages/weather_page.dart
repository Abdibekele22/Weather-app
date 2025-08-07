import 'package:flutter/material.dart';
import '../services/weather_service.dart';
import '../models/weather_model.dart';
class WeatherPage extends StatefulWidget{
  const WeatherPage({super.key});


  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage>{
  //api Key
 final _WeatherService = WeatherService('6e24941b03c6d54fc1147001b8d1c806');
 Weather? _weather;
 
 //fetch weather
 _fetchWeather()async{
  String cityName = await _WeatherService.getCurrenCity();
 // _weather = await _WeatherService.getWeather(cityName);
 try{
  final weather = await _WeatherService.getWeather(cityName);
 setState(() {
  _weather = _weather;
 });
 }

catch(e){
  print(e);
}
 }
 @override
 void initState(){
  super.initState();
  _fetchWeather();
 }

 @override
 Widget build(BuildContext context){
  return Scaffold(
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(_weather?.cityName ?? 'loading city..'),
          
          Text('${_weather?.temperature.round()}°C'),

        ],
      ),
    ),



  );
 }

}