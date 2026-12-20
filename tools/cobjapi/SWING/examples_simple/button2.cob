*>******************************************************************************
*>  This file is part of cobjapi.
*>
*>  button2.cob is free software: you can redistribute it and/or 
*>  modify it under the terms of the GNU Lesser General Public License as 
*>  published by the Free Software Foundation, either version 3 of the License,
*>  or (at your option) any later version.
*>
*>  button2.cob is distributed in the hope that it will be useful, 
*>  but WITHOUT ANY WARRANTY; without even the implied warranty of 
*>  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
*>  See the GNU Lesser General Public License for more details.
*>
*>  You should have received a copy of the GNU Lesser General Public License 
*>  along with button2.cob.
*>  If not, see <http://www.gnu.org/licenses/>.
*>******************************************************************************

*>******************************************************************************
*> Program:      button2.cob
*>
*> Purpose:      Example GnuCOBOL program for JAPI
*>
*> Author:       Laszlo Erdos - https://www.facebook.com/wortfee
*>
*> Date-Written: 2026.12.20
*>
*> Tectonics:    Example for static link.
*>               cobc -x -free button2.cob cobjapi.o \
*>                                        japilib.o \
*>                                        imageio.o \
*>                                        fileselect.o
*>
*> Usage:        ./button2.exe
*>
*>******************************************************************************
*> Date       Name / Change description 
*> ========== ==================================================================
*> 2003.02.26 This comment is only for History. The latest Version (V1.0.6) of 
*>            JAPI was released on 02/26/2003. Homepage: http://www.japi.de 
*>------------------------------------------------------------------------------
*> 2026.12.20 Laszlo Erdos: 
*>            - GnuCOBOL support for JAPI added. 
*>            - button2.cob created. 
*>******************************************************************************

 IDENTIFICATION DIVISION.
 PROGRAM-ID. button2.

 ENVIRONMENT DIVISION.
 CONFIGURATION SECTION.
 REPOSITORY.
    FUNCTION ALL INTRINSIC
    COPY "CobjapiFunctions.cpy".

 DATA DIVISION.

 WORKING-STORAGE SECTION.
 COPY "CobjapiConstants.cpy".
 
*> function return value 
 01 WS-RET                             BINARY-LONG.

*> GUI elements
 01 WS-FRAME                           BINARY-LONG.
 01 WS-BUTTON                          BINARY-LONG.
 01 WS-OBJ                             BINARY-LONG.
 
*> function args 
 01 WS-DEBUG-LEVEL                     BINARY-LONG.
 01 WS-WIDTH                           BINARY-LONG.
 01 WS-HEIGHT                          BINARY-LONG.
 01 WS-XPOS                            BINARY-LONG.
 01 WS-YPOS                            BINARY-LONG.

 01 WS-HTML-TEXT                       PIC X(500).
 01 WS-CUST-NAME                       PIC X(15) VALUE "John Doe".
 01 WS-BALANCE                         PIC X(10) VALUE "$1,250.00". 
	   
 PROCEDURE DIVISION.

*>------------------------------------------------------------------------------
 MAIN-BUTTON2 SECTION.
*>------------------------------------------------------------------------------

*>  MOVE 5 TO WS-DEBUG-LEVEL
*>  MOVE J-SETDEBUG(WS-DEBUG-LEVEL) TO WS-RET
 
    MOVE J-START() TO WS-RET
    IF WS-RET = ZEROES
    THEN
       DISPLAY "can't connect to server"
       STOP RUN
    END-IF

*>  Generate GUI Objects    
    MOVE J-FRAME("Button with HTML") TO WS-FRAME  
*>  set frame size    
    MOVE 640 TO WS-WIDTH 
    MOVE 480 TO WS-HEIGHT 
    MOVE J-SETSIZE(WS-FRAME, WS-WIDTH, WS-HEIGHT) TO WS-RET

*>  button 1, Basic Text Styling (Primitive)
    MOVE "<html><b>Bold</b>, <i>Italic</i>, <u>Underlined</u>, <s>Strikethrough</s></html>"
	  TO WS-HTML-TEXT
    MOVE J-BUTTON(WS-FRAME, WS-HTML-TEXT) TO WS-BUTTON
    MOVE  10 TO WS-XPOS
    MOVE  10 TO WS-YPOS
    MOVE J-SETPOS(WS-BUTTON, WS-XPOS, WS-YPOS)     TO WS-RET

*>  button 2, Line Breaks & Colors (Simple)
    MOVE SPACES TO WS-HTML-TEXT
    STRING "<html>"
           "Line 1: Normal Text<br>"
           "Line 2: <font color='red'>Red Text</font><br>"
           "Line 3: <font size='5' color='blue'>Large Blue Text</font>"
           "</html>" DELIMITED BY SIZE 
      INTO WS-HTML-TEXT
    END-STRING
    MOVE J-BUTTON(WS-FRAME, WS-HTML-TEXT) TO WS-BUTTON
    MOVE  10 TO WS-XPOS
    MOVE  50 TO WS-YPOS
    MOVE J-SETPOS(WS-BUTTON, WS-XPOS, WS-YPOS)     TO WS-RET

*>  button 3, Headings, Lists & Horizontal Rules (Intermediate)
    MOVE SPACES TO WS-HTML-TEXT
    STRING "<html>"
           "<h3>Task Overview</h3>"
           "<hr>"
           "<ul>"
           "<li>Read input file</li>"
           "<li>Validate records</li>"
           "<li><b>Update database</b></li>"
           "</ul>"
           "</html>" DELIMITED BY SIZE
      INTO WS-HTML-TEXT
    END-STRING
    MOVE J-BUTTON(WS-FRAME, WS-HTML-TEXT) TO WS-BUTTON
    MOVE  10 TO WS-XPOS
    MOVE 140 TO WS-YPOS
    MOVE J-SETPOS(WS-BUTTON, WS-XPOS, WS-YPOS)     TO WS-RET

*>  button 4, Inline CSS Styling (Advanced)
    MOVE SPACES TO WS-HTML-TEXT
    STRING "<html>"
           "<div style='background-color: #e8f4f8; "
           "border: 1px solid #0077b6; padding: 8px;'>"
           "<span style='color: #0077b6; font-weight: bold;'>INFO:</span> "
           "Batch processing completed successfully."
           "</div>"
           "</html>" DELIMITED BY SIZE
      INTO WS-HTML-TEXT
    END-STRING
    MOVE J-BUTTON(WS-FRAME, WS-HTML-TEXT) TO WS-BUTTON
    MOVE  10 TO WS-XPOS
    MOVE 260 TO WS-YPOS
    MOVE J-SETPOS(WS-BUTTON, WS-XPOS, WS-YPOS)     TO WS-RET

*>  button 5, Tables & Dynamic COBOL Data (Complex)
    MOVE SPACES TO WS-HTML-TEXT
    STRING "<html>"
           "<table border='1' cellpadding='4' cellspacing='0'>"
           "<tr bgcolor='#dddddd'><th>Field</th><th>Value</th></tr>"
           "<tr><td>Customer</td><td>" WS-CUST-NAME "</td></tr>"
           "<tr><td>Balance</td><td align='right'>"
           "<font color='green'><b>" WS-BALANCE "</b></font></td></tr>"
           "</table>"
           "</html>" DELIMITED BY SIZE
      INTO WS-HTML-TEXT
    END-STRING
    MOVE J-BUTTON(WS-FRAME, WS-HTML-TEXT) TO WS-BUTTON
    MOVE  10 TO WS-XPOS
    MOVE 330 TO WS-YPOS
    MOVE J-SETPOS(WS-BUTTON, WS-XPOS, WS-YPOS)     TO WS-RET

*>  button 6, lines with <div>
    MOVE SPACES TO WS-HTML-TEXT
    STRING "<html>"
           "<b>1. Thin blue solid line (1px):</b>"
           "<div style='border-bottom: 1px solid #0066cc; width: 250px;'></div><br>"
           
           "<b>2. Thick red solid line (4px):</b>"
           "<div style='border-bottom: 4px solid #cc0000; width: 250px;'></div><br>"
           "</html>" DELIMITED BY SIZE
      INTO WS-HTML-TEXT
    END-STRING
    MOVE J-BUTTON(WS-FRAME, WS-HTML-TEXT) TO WS-BUTTON
    MOVE 300 TO WS-XPOS
    MOVE  10 TO WS-YPOS
    MOVE J-SETPOS(WS-BUTTON, WS-XPOS, WS-YPOS)     TO WS-RET
    MOVE 200 TO WS-WIDTH
    MOVE 100 TO WS-HEIGHT
    MOVE J-SETSIZE(WS-BUTTON, WS-WIDTH, WS-HEIGHT) TO WS-RET

*>  button 7, lines with <div>
    MOVE SPACES TO WS-HTML-TEXT
    STRING "<html>"
           "<b>3. Green dashed line (2px):</b>"
           "<div style='border-bottom: 2px dashed #009933; width: 250px;'></div><br>"
           
           "<b>4. Orange dotted line (3px):</b>"
           "<div style='border-bottom: 3px dotted #ff6600; width: 250px;'></div>"
           "</html>" DELIMITED BY SIZE
      INTO WS-HTML-TEXT
    END-STRING
    MOVE J-BUTTON(WS-FRAME, WS-HTML-TEXT) TO WS-BUTTON
    MOVE 300 TO WS-XPOS
    MOVE 120 TO WS-YPOS
    MOVE J-SETPOS(WS-BUTTON, WS-XPOS, WS-YPOS)     TO WS-RET
    MOVE 200 TO WS-WIDTH
    MOVE 100 TO WS-HEIGHT
    MOVE J-SETSIZE(WS-BUTTON, WS-WIDTH, WS-HEIGHT) TO WS-RET

    MOVE J-SHOW(WS-FRAME) TO WS-RET

*>  Waiting for actions
    PERFORM FOREVER
       MOVE J-NEXTACTION() TO WS-OBJ

       IF WS-OBJ = WS-FRAME
       THEN
          EXIT PERFORM
       END-IF
    END-PERFORM
    
    MOVE J-QUIT() TO WS-RET

    STOP RUN
    
    .
 MAIN-BUTTON2-EX.
    EXIT.
 END PROGRAM button2.
