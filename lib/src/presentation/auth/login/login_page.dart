import 'package:app_ventas/src/presentation/widgets/DeafaultTextField.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,        
        child: Stack(
          alignment: Alignment.center,
          children: [
            Image.asset(
              'assets/img/fondito.jpg',
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              fit:BoxFit.cover,
              color: Colors.black54,
              colorBlendMode: BlendMode.darken,
              ),
            Container(
              width: MediaQuery.of(context).size.width*0.85,
              height: MediaQuery.of(context).size.height*0.75,
              decoration: BoxDecoration(
                color: Color.fromRGBO(255, 255, 255, 0.3),
                borderRadius: BorderRadius.all(Radius.circular(25))
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(
                    Icons.person,
                    color: Colors.white,
                    size: 125,
                  ),
                  Text(
                    'LOGIN',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(left: 25, right: 25),
                    child: Deafaulttextfield(
                      label: 'Correo Elctrónico',
                      icon: Icons.email,
                      onChanged: (text){
                        print('Text:${text}');
                      },
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(left: 25, right: 25),
                    child:  Deafaulttextfield(
                      label: 'Contraseña',
                      icon: Icons.lock,
                      onChanged: (text){
                        print('Text:${text}');
                      },
                      obscureText: true,
                    ),
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width,
                    height: 50,
                    margin: EdgeInsets.only(left: 25, right: 25, top: 25, bottom: 15),
                    child: ElevatedButton(
                      onPressed: (){}, 
                      style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      ),
                      child: Text(
                        'INICIAR SESIÓN',
                      style: TextStyle(
                        color: Colors.black
                      ),
                      ),     
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 65,
                        height: 1,
                        color: Colors.white,
                        margin: EdgeInsets.only(right: 5),
                      ),
                      Text(
                        'No tienes cuenta?',
                        style: TextStyle(
                          color:Colors.white,
                          fontSize: 17
                        ),
                        ),
                      Container(
                        width: 65,
                        height: 1,
                        color: Colors.white,
                        margin: EdgeInsets.only(left: 5),
                      ),
                    ],
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width,
                    height: 50,
                    margin: EdgeInsets.only(left: 25, right: 25, top: 15),
                    child: ElevatedButton(
                      onPressed: (){}, 
                      style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      ),
                      child: Text(
                        'REGISTRATE',
                      style: TextStyle(
                        color: Colors.white
                      ),
                      ),     
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}