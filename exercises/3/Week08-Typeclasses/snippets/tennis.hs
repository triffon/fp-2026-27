main :: IO()
main = do
    print $ season2017

-- Моделираме данните само с вградени типове (низове, числа, наредени
-- двойки/тройки, списъци) и им даваме имена чрез синоними на типове (type).
-- Синонимът не създава нов тип - Name е същото като String, но сигнатурите
-- стават четими и казват какво означава всяко поле.
type Name = String
type PointsWon = Int
type SetsLost = Int
-- Тенисист = (име, спечелени точки, загубени сетове).
type TennisPlayer = (Name, PointsWon, SetsLost)
-- Турнир = (име, класиране на най-добрите играчи).
type Tournament = (Name, [TennisPlayer])

-- print работи направо върху season2017, защото всички вградени типове тук са
-- инстанции на Show, а инстанциите за списъци и наредени n-торки се получават
-- автоматично, щом компонентите им са Show.
season2017 :: [Tournament]
season2017 = [
    ("Australian Open", [
        ("Roger Federer", 2000, 10),
        ("Rafael Nadal", 1200, 12),
        ("Grigor Dimitrov", 720, 5),
        ("Stan Wawrinka", 720, 7)
        ]),
    ("Roland Garros", [
        ("Rafael Nadal", 2000, 0),
        ("Stan Wawrinka", 1200, 5),
        ("Dominic Thiem", 720, 6),
        ("Andy Murray", 720, 7)
        ]),
    ("Wimbledon", [
        ("Roger Federer", 2000, 0),
        ("Marin Cilic", 1200, 5),
        ("Tomas Berdych", 720, 3),
        ("Sam Querrey", 720, 11)
        ]),
    ("US Open", [
        ("Rafael Nadal", 2000, 4),
        ("Kevin Anderson", 1200, 8),
        ("Juan Martin del Potro", 720, 7),
        ("Pablo Carreno Busta", 720, 9)
        ])
    ]

-- Измислете си задачи върху тези данни (напр. общо точки на играч за сезона,
-- играчът с най-малко загубени сетове, турнирите, в които участва даден играч).
-- Пишете функциите с pattern matching по тройките: \ (name, points, sets) -> ...
