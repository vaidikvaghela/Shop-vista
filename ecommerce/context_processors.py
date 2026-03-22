from .models import Cart, Category


def cart_count(request):
    count = 0
    categories = []
    try:
        if request.user.is_authenticated:
            cart = Cart.objects.filter(user=request.user).first()
        else:
            session_key = request.session.session_key
            cart = Cart.objects.filter(session_key=session_key).first() if session_key else None
        if cart:
            count = cart.item_count
        categories = list(Category.objects.all())
    except Exception:
        pass
    return {'cart_count': count, 'categories': categories}
