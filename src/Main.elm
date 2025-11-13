module Main exposing (main)

import Browser
import Html exposing (Html, a, b, div, h1, h2, li, p, table, tbody, td, text, tr, ul)
import Html.Attributes exposing (class, href, style)



-- MODEL


type alias Model =
    ()


init : () -> ( Model, Cmd Msg )
init _ =
    ( (), Cmd.none )



-- UPDATE


type Msg
    = Never


update : Msg -> Model -> ( Model, Cmd Msg )
update msg model =
    ( model, Cmd.none )



-- VIEW


view : Model -> Html Msg
view model =
    div [ class "cv-container" ]
        [ viewHeader
        , viewSummary
        , viewSection "Work Experience"
            [ viewExperienceEntry1
            , viewExperienceEntry2
            ]
        , viewSection "Projects"
            [ viewProjectEntry1
            , viewProjectEntry2
            , viewProjectEntry3
            , viewProjectEntry4
            ]
        , viewSection "Education"
            [ viewEducationEntry1
            , viewEducationEntry2
            , viewEducationEntry3
            ]
        , viewSection "Technical & Professional Skills"
            [ viewSkills ]
        , viewSection "Professional Membership"
            [ viewMembership ]
        , viewSection "Awards & Achievements"
            [ viewAwards ]
        , viewSection "Interests & Qualifications"
            [ viewInterests ]
        ]


viewHeader : Html Msg
viewHeader =
    div [ class "cv-header" ]
        [ h1 [ class "cv-name" ] [ text "Sam Wilson" ]
        , p [ class "cv-contact" ]
            [ a [ href "mailto:samwilson020@gmail.com" ] [ text "samwilson020@gmail.com" ]
            , text " · +44 7428 013459 · "
            , a [ href "https://linkedin.com/in/sam-wilson" ] [ text "in/sam-wilson" ]
            ]
        ]


viewSummary : Html Msg
viewSummary =
    div [ class "cv-summary" ]
        [ p [ class "cv-summary-text" ]
            [ text "First-class MEng Mechatronics & Robotics graduate (University of Leeds) with a year-in-industry at CERN. Proven expertise in C++, Python, and ROS from developing complex robotic control software and test systems. Seeking a challenging graduate role at the intersection of systems thinking, robotic intelligence, and technology."
            ]
        ]


viewSection : String -> List (Html Msg) -> Html Msg
viewSection title content =
    div [ class "cv-section" ]
        ([ h2
            [ class "cv-section-title" ]
            [ text title ]
         ]
            ++ content
        )


viewEntry : String -> String -> String -> List (Html Msg) -> Html Msg
viewEntry title dates institution items =
    div [ class "cv-entry" ]
        [ -- Header line with title and dates
          div [ class "cv-entry-header" ]
            [ b [ class "cv-entry-title" ] [ text title ]
            , b [ class "cv-entry-dates" ] [ text dates ]
            ]
        , -- Institution line
          if String.isEmpty institution then
            text ""

          else
            p [ class "cv-entry-institution" ] [ text institution ]
        , -- Bullet points
          if List.isEmpty items then
            text ""

          else
            ul [ class "cv-entry-list" ] items
        ]



-- WORK EXPERIENCE ENTRIES


viewExperienceEntry1 : Html Msg
viewExperienceEntry1 =
    viewEntry "Technical Student - Industrial Placement"
        "September 2023 — August 2024"
        "European Organisation for Nuclear Research (CERN)"
        [ li [] [ text "Wrote and executed automated test plans using Robot Framework and Python to validate the functionality and reliability of the SamBuCa motion control system for mechatronics applications at CERN, ensuring its suitability for critical accelerator-component alignment tasks" ]
        , li [] [ text "Collaborated with engineers to enhance the SamBuCa C++ motion library with critical features such as hardware-triggered motions, extended stepper-motor status reporting, and integrated axis homing functionality" ]
        , li [] [ text "Communicated a technical presentation on the principles and applications of Behaviour-Driven Development to the Controls, Electronics, and Mechatronics group at CERN" ]
        , li [] [ text "Participated in Agile development processes, including sprint planning, daily stand-ups, and retrospectives" ]
        ]


viewExperienceEntry2 : Html Msg
viewExperienceEntry2 =
    viewEntry "Summer Placement Engineer"
        "June 2025 — August 2025"
        "University of Leeds Real Robotics Laboratory"
        [ li [] [ text "Co-led a four-person engineering team to advance a portable everting vine robot designed for remote deployment in a challenging environment, the Great Pyramid, Egypt" ]
        , li [] [ text "Improved core software in ROS 2, implementing PID control for pressure regulation, reading sensor data (pressure/temperature), managing LEDs and multiple camera feeds and scripted simplified control interfaces" ]
        , li [] [ text "Containerised ROS environment on Raspberry Pi 5 using Docker Compose; handled the necessary hardware configuration and device tree setup" ]
        ]



-- PROJECT ENTRIES


viewProjectEntry1 : Html Msg
viewProjectEntry1 =
    viewEntry "Robots to explore through small holes"
        ""
        ""
        [ li [] [ text "Led a 5-person engineering team on an industrially-linked project, managing delegation, technical support, and crisis management to guide a robotic system from initial concept to field deployment while acting as the key technical liaison to stakeholders" ]
        , li [] [ text "Implemented robust software solutions for system control, including integrating peripherals (LEDs, cameras) with an existing Robot Operating System (ROS) codebase" ]
        , li [] [ text "Produced solutions to critical hardware/OS incompatibilities by using Docker containerisation to deploy all required control software for the project, ensuring full compatibility with the existing codebase" ]
        , li []
            [ text "Performed theoretical analysis and modelling in MATLAB to inform key design decisions, including:"
            , ul []
                [ li [] [ text "Modelled Nitinol guidewire deflection using cantilever beam theory to determine optimal deployment parameters for inserting a camera attached to the end of the wire into a 2 mm tall crack" ]
                , li [] [ text "Analysed the mechanics of soft-robots (LDPE vine), calculating theoretical pressure limits and buckling behaviour to guide camera placement" ]
                ]
            ]
        ]


viewProjectEntry2 : Html Msg
viewProjectEntry2 =
    viewEntry "Real-Time 3D Racing Game on an ARM-Based Embedded System"
        ""
        ""
        [ li [] [ text "Set up a layered IrDA communication protocol in C for an ARM Cortex-A9 embedded system (DE1-SoC) to enable real-time, multiplayer gameplay" ]
        , li [] [ text "Designed and implemented a primary/secondary (master/slave) state machine to manage half-duplex communication, preventing data collisions and packet loss" ]
        , li [] [ text "Built robust data serialisation, packet-framing (using COBS), and deserialisation functions to reliably transmit data structures over an 8-bit UART interface" ]
        , li [] [ text "Created a non-blocking API with `fail fast' error handling and conducted comprehensive unit and integration testing to validate driver stability, achieving a ~30-40 Hz update frequency" ]
        ]


viewProjectEntry3 : Html Msg
viewProjectEntry3 =
    viewEntry "FPGA-Based Parallel Boids Flocking Simulation in Verilog"
        ""
        ""
        [ li [] [ text "Designed and implemented core Boids flocking algorithms (separation, alignment, cohesion) in Verilog for parallel execution on a Cyclone-V FPGA" ]
        , li [] [ text "Developed parameterised fixed-point arithmetic modules in Verilog and adapted third-party IP for signed division, enabling accurate simulation calculations" ]
        , li [] [ text "Engineered pipelined hybrid state machines for Boid rule implementation, enhancing timing resilience in complex combinational logic chains" ]
        , li [] [ text "Created comprehensive ModelSim testbenches for hierarchical module verification, enabling systematic debugging and validation of the Verilog implementation" ]
        , li [] [ text "Devised a hardware validation system on the DE1-SoC board, utilising peripherals (switches, buttons, 7-segment displays) to test and interact with the BoidCore module in real-time" ]
        , li [] [ text "Upgraded the hardware test setup to allow dynamic adjustment of Boid rule gains via board peripherals, overcoming long compilation times during parameter tuning" ]
        ]


viewProjectEntry4 : Html Msg
viewProjectEntry4 =
    viewEntry "Machine Learning for IMU Human Activity Recognition"
        ""
        ""
        [ li [] [ text "Constructed a complete data processing pipeline for multi-modal IMU sensor data, incorporating linear interpolation for missing values and moving average filtering to reduce signal noise" ]
        , li [] [ text "Engineered 441 predictive features from raw time-series data (accelerometer, gyroscope, magnetometer) using a sliding window technique" ]
        , li [] [ text "Trained and comparatively analysed four machine learning models (ANN, SVM, CNN, Random Forest), achieving a 95.6% test accuracy with an optimised SVM on the full feature set" ]
        , li [] [ text "Implemented Maximum Relevance and Minimum Redundancy (MRMR) feature selection and a brute-force segment analysis to identify critical data sources" ]
        , li [] [ text "Demonstrated significant model optimisation by isolating the most predictive segment; this single-sensor model improved ANN accuracy from 92.9% to 99.3%, proving that redundant sensor data was detrimental to performance" ]
        ]



-- EDUCATION ENTRIES


viewEducationEntry1 : Html Msg
viewEducationEntry1 =
    viewEntry "MEng and BEng in Mechatronics and Robotics, University of Leeds" "2020 — 2025" "First Class Honours" []


viewEducationEntry2 : Html Msg
viewEducationEntry2 =
    viewEntry "Queen Elizabeth Sixth Form College, Darlington" "2018 — 2020" "A Levels: Mathematics – A*, Psychology – A*, Physics – A, EPQ – A" []


viewEducationEntry3 : Html Msg
viewEducationEntry3 =
    viewEntry "Teesdale School, Barnard Castle" "2013 — 2018" "GCSEs: Achieved 9 GCSEs at grades 9 to 7, including Maths and English at grade 9" []



-- OTHER SECTIONS


viewSkills : Html Msg
viewSkills =
    table [ class "skills-table" ]
        [ tbody []
            [ tr []
                [ td [ class "skills-table-key" ] [ text "Programming" ]
                , td [] [ text "Python, C/C++, MATLAB, Verilog" ]
                ]
            , tr []
                [ td [ class "skills-table-key" ] [ text "Robotics & CAD" ]
                , td [] [ text "ROS, Gazebo, Robot Framework, SolidWorks" ]
                ]
            , tr []
                [ td [ class "skills-table-key" ] [ text "Software & Methodologies" ]
                , td [] [ text "Git, Linux, LaTeX, Agile Methodologies, Systems Thinking" ]
                ]
            ]
        ]


viewMembership : Html Msg
viewMembership =
    ul [ class "cv-list" ]
        [ li [] [ text "Graduate Member of the Institute of Engineering and Technology (IET)" ] ]


viewAwards : Html Msg
viewAwards =
    ul [ class "cv-list" ]
        [ li [] [ text "Best Overall Classification for MEng and BEng Mechatronics and Robotics at the University of Leeds" ] ]


viewInterests : Html Msg
viewInterests =
    ul [ class "cv-list" ]
        [ li [] [ text "Paddle UK: White Water Kayak Leader, Paddlesport Instructor, Progressive White Water Award" ]
        , li [] [ text "REC Outdoor First Aid Certification" ]
        , li [] [ text "Active white water kayaker and skier, demonstrating risk assessment and decision-making in challenging environments" ]
        ]



-- MAIN


main : Program () Model Msg
main =
    Browser.element
        { init = init
        , view = view
        , update = update
        , subscriptions = \_ -> Sub.none
        }
