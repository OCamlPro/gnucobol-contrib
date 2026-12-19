*>******************************************************************************
*>  This file is part of cobjapi.
*>
*>  panel2.cob is free software: you can redistribute it and/or 
*>  modify it under the terms of the GNU Lesser General Public License as 
*>  published by the Free Software Foundation, either version 3 of the License,
*>  or (at your option) any later version.
*>
*>  panel2.cob is distributed in the hope that it will be useful, 
*>  but WITHOUT ANY WARRANTY; without even the implied warranty of 
*>  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
*>  See the GNU Lesser General Public License for more details.
*>
*>  You should have received a copy of the GNU Lesser General Public License 
*>  along with panel2.cob.
*>  If not, see <http://www.gnu.org/licenses/>.
*>******************************************************************************

*>******************************************************************************
*> Program:      panel2.cob
*>
*> Purpose:      Example GnuCOBOL program for JAPI
*>
*> Author:       Laszlo Erdos - https://www.facebook.com/wortfee
*>
*> Date-Written: 2026.12.19
*>
*> Tectonics:    Example for static link.
*>               cobc -x -free panel2.cob cobjapi.o \
*>                                        japilib.o \
*>                                        imageio.o \
*>                                        fileselect.o
*>
*> Usage:        ./panel2.exe
*>
*>******************************************************************************
*> Date       Name / Change description 
*> ========== ==================================================================
*> 2003.02.26 This comment is only for History. The latest Version (V1.0.6) of 
*>            JAPI was released on 02/26/2003. Homepage: http://www.japi.de 
*>------------------------------------------------------------------------------
*> 2026.12.19 Laszlo Erdos: 
*>            - GnuCOBOL support for JAPI added. 
*>            - panel2.cob created. 
*>******************************************************************************

 IDENTIFICATION DIVISION.
 PROGRAM-ID. panel2.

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
 01 WS-PANEL                           BINARY-LONG.
 01 WS-OBJ                             BINARY-LONG.
 
*> function args 
 01 WS-DEBUG-LEVEL                     BINARY-LONG.
 01 WS-WIDTH                           BINARY-LONG.
 01 WS-HEIGHT                          BINARY-LONG.
 01 WS-XPOS                            BINARY-LONG.
 01 WS-YPOS                            BINARY-LONG.
 01 WS-R                               BINARY-LONG.
 01 WS-G                               BINARY-LONG.
 01 WS-B                               BINARY-LONG.

 PROCEDURE DIVISION.

*>------------------------------------------------------------------------------
 MAIN-PANEL2 SECTION.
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
    MOVE J-FRAME("Lines with panels") TO WS-FRAME  
*>  set frame size    
    MOVE 640 TO WS-WIDTH 
    MOVE 480 TO WS-HEIGHT 
    MOVE J-SETSIZE(WS-FRAME, WS-WIDTH, WS-HEIGHT) TO WS-RET

*>  line 1
    MOVE J-PANEL(WS-FRAME)            TO WS-PANEL
    MOVE   0 TO WS-R
    MOVE   0 TO WS-G
    MOVE   0 TO WS-B
	MOVE J-SETCOLORBG(WS-PANEL, WS-R, WS-G, WS-B) TO WS-RET
    MOVE  10 TO WS-XPOS
    MOVE  10 TO WS-YPOS
    MOVE J-SETPOS(WS-PANEL, WS-XPOS, WS-YPOS)     TO WS-RET
    MOVE 600 TO WS-WIDTH
    MOVE   5 TO WS-HEIGHT
    MOVE J-SETSIZE(WS-PANEL, WS-WIDTH, WS-HEIGHT) TO WS-RET

*>  line 2
    MOVE J-PANEL(WS-FRAME)            TO WS-PANEL
    MOVE 255 TO WS-R
    MOVE   0 TO WS-G
    MOVE   0 TO WS-B
	MOVE J-SETCOLORBG(WS-PANEL, WS-R, WS-G, WS-B) TO WS-RET
    MOVE  10 TO WS-XPOS
    MOVE  40 TO WS-YPOS
    MOVE J-SETPOS(WS-PANEL, WS-XPOS, WS-YPOS)     TO WS-RET
    MOVE 600 TO WS-WIDTH
    MOVE   6 TO WS-HEIGHT
    MOVE J-SETSIZE(WS-PANEL, WS-WIDTH, WS-HEIGHT) TO WS-RET

*>  line 3
    MOVE J-PANEL(WS-FRAME)            TO WS-PANEL
    MOVE   0 TO WS-R
    MOVE 255 TO WS-G
    MOVE   0 TO WS-B
	MOVE J-SETCOLORBG(WS-PANEL, WS-R, WS-G, WS-B) TO WS-RET
    MOVE  10 TO WS-XPOS
    MOVE  80 TO WS-YPOS
    MOVE J-SETPOS(WS-PANEL, WS-XPOS, WS-YPOS)     TO WS-RET
    MOVE 600 TO WS-WIDTH
    MOVE   7 TO WS-HEIGHT
    MOVE J-SETSIZE(WS-PANEL, WS-WIDTH, WS-HEIGHT) TO WS-RET

*>  line 4
    MOVE J-PANEL(WS-FRAME)            TO WS-PANEL
    MOVE   0 TO WS-R
    MOVE   0 TO WS-G
    MOVE 255 TO WS-B
	MOVE J-SETCOLORBG(WS-PANEL, WS-R, WS-G, WS-B) TO WS-RET
    MOVE  10 TO WS-XPOS
    MOVE 120 TO WS-YPOS
    MOVE J-SETPOS(WS-PANEL, WS-XPOS, WS-YPOS)     TO WS-RET
    MOVE 600 TO WS-WIDTH
    MOVE   8 TO WS-HEIGHT
    MOVE J-SETSIZE(WS-PANEL, WS-WIDTH, WS-HEIGHT) TO WS-RET

*>  line 5
    MOVE J-PANEL(WS-FRAME)            TO WS-PANEL
    MOVE 255 TO WS-R
    MOVE 255 TO WS-G
    MOVE   0 TO WS-B
	MOVE J-SETCOLORBG(WS-PANEL, WS-R, WS-G, WS-B) TO WS-RET
    MOVE  10 TO WS-XPOS
    MOVE 160 TO WS-YPOS
    MOVE J-SETPOS(WS-PANEL, WS-XPOS, WS-YPOS)     TO WS-RET
    MOVE 600 TO WS-WIDTH
    MOVE   9 TO WS-HEIGHT
    MOVE J-SETSIZE(WS-PANEL, WS-WIDTH, WS-HEIGHT) TO WS-RET

*>  line 6
    MOVE J-PANEL(WS-FRAME)            TO WS-PANEL
    MOVE   0 TO WS-R
    MOVE 255 TO WS-G
    MOVE 255 TO WS-B
	MOVE J-SETCOLORBG(WS-PANEL, WS-R, WS-G, WS-B) TO WS-RET
    MOVE  10 TO WS-XPOS
    MOVE 200 TO WS-YPOS
    MOVE J-SETPOS(WS-PANEL, WS-XPOS, WS-YPOS)     TO WS-RET
    MOVE 600 TO WS-WIDTH
    MOVE  10 TO WS-HEIGHT
    MOVE J-SETSIZE(WS-PANEL, WS-WIDTH, WS-HEIGHT) TO WS-RET

*>  line 7
    MOVE J-PANEL(WS-FRAME)            TO WS-PANEL
    MOVE 255 TO WS-R
    MOVE   0 TO WS-G
    MOVE 255 TO WS-B
	MOVE J-SETCOLORBG(WS-PANEL, WS-R, WS-G, WS-B) TO WS-RET
    MOVE  10 TO WS-XPOS
    MOVE 240 TO WS-YPOS
    MOVE J-SETPOS(WS-PANEL, WS-XPOS, WS-YPOS)     TO WS-RET
    MOVE 600 TO WS-WIDTH
    MOVE  11 TO WS-HEIGHT
    MOVE J-SETSIZE(WS-PANEL, WS-WIDTH, WS-HEIGHT) TO WS-RET

*>  line 8
    MOVE J-PANEL(WS-FRAME)            TO WS-PANEL
    MOVE 128 TO WS-R
    MOVE 128 TO WS-G
    MOVE 128 TO WS-B
	MOVE J-SETCOLORBG(WS-PANEL, WS-R, WS-G, WS-B) TO WS-RET
    MOVE  10 TO WS-XPOS
    MOVE 280 TO WS-YPOS
    MOVE J-SETPOS(WS-PANEL, WS-XPOS, WS-YPOS)     TO WS-RET
    MOVE 600 TO WS-WIDTH
    MOVE  12 TO WS-HEIGHT
    MOVE J-SETSIZE(WS-PANEL, WS-WIDTH, WS-HEIGHT) TO WS-RET

*>  line 9
    MOVE J-PANEL(WS-FRAME)            TO WS-PANEL
    MOVE 128 TO WS-R
    MOVE   0 TO WS-G
    MOVE 128 TO WS-B
	MOVE J-SETCOLORBG(WS-PANEL, WS-R, WS-G, WS-B) TO WS-RET
    MOVE  10 TO WS-XPOS
    MOVE 320 TO WS-YPOS
    MOVE J-SETPOS(WS-PANEL, WS-XPOS, WS-YPOS)     TO WS-RET
    MOVE 600 TO WS-WIDTH
    MOVE  13 TO WS-HEIGHT
    MOVE J-SETSIZE(WS-PANEL, WS-WIDTH, WS-HEIGHT) TO WS-RET

*>  line 10
    MOVE J-PANEL(WS-FRAME)            TO WS-PANEL
    MOVE   0 TO WS-R
    MOVE   0 TO WS-G
    MOVE 128 TO WS-B
	MOVE J-SETCOLORBG(WS-PANEL, WS-R, WS-G, WS-B) TO WS-RET
    MOVE  10 TO WS-XPOS
    MOVE 360 TO WS-YPOS
    MOVE J-SETPOS(WS-PANEL, WS-XPOS, WS-YPOS)     TO WS-RET
    MOVE 600 TO WS-WIDTH
    MOVE  14 TO WS-HEIGHT
    MOVE J-SETSIZE(WS-PANEL, WS-WIDTH, WS-HEIGHT) TO WS-RET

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
 MAIN-PANEL2-EX.
    EXIT.
 END PROGRAM panel2.
