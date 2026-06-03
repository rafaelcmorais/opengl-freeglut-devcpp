#include <GL\glut.h>
void redesenha(){
 glClearColor(1.0, 1.0, 1.0, 0.0);
 glClear(GL_COLOR_BUFFER_BIT );

 glPointSize(5.0);
 glColor3f(1.0, 0.0, 0.0);
 glBegin(GL_POINTS);
glVertex2f(0, 0);
 glEnd();
 glFlush();
}
int main(int argc, char **argv) {
 glutInit(&argc, argv);
 glutInitDisplayMode(GLUT_SINGLE | GLUT_RGB );
 glutInitWindowSize(400, 400);
 glutInitWindowPosition(0, 0);
 glutCreateWindow("Projeto TESTE 01");
 gluOrtho2D(-20, 20, -20, 20);
 glutDisplayFunc(redesenha);
 glutMainLoop();

 return(0);
}
