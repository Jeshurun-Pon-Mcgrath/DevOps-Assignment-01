from app import total_price

def test_price():
    assert total_price(500, 2) == 1000

def test_zero():
    assert total_price(500, 0) == 0
