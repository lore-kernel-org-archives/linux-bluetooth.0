Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797699473;
	b=yDjCP+CvTHKTViaWS5Qe/RGWof2nr7pKoJarvBV7Tqs+0CYgQNgjskHypw8g6UgMhIB3
	 ZvHnfi+Ckp+/NYrS4ygfNArMR23uF3T2VeMNLjnCRYOXzs4DlzAoUxPUvvCzZ8acWdbai
	 EWOUutV9VqWfldXovFqG14Pwe/4zzg0kHfM/j3rQHy/xtkTRf5mxolmFyFnBETtOvPp87
	 0g96vV56VnMzpADWPGC3SwIRaqXjfYQTXFVh21EizPUJP174K+PjnpKt0Wp2oCMX+7v2g
	 9IY3F+8gdN/pF81JeiD8IaTLCO6QRhZ6nZGX4Vm/DxAFMPxFEv94eDD9czUQTl/4isg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797699473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Message-ID:Date:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PdyhwZDInlTB2ei6wxPXFF/p1Ny/7ZNUV+1lbgvl8ng=;
	b=M5/Tg5vSYutJApYkVQOZ306YGx+uWpTo7db3wegL6B2qmCLcBnlgR7fbqlc4K9PQtrAZ
	 mtGYmNCVqTZEvj7wzZEI6hK0sGKbs18SxG9McUdGBR66dNqxYEiTTaSYnDdjF400+D6Ep
	 jKyndAEEGn8jCphZbrv9k2uRmnEG9KZQlCB7QDk71iMs3gIdzz8QtQtAbGCo/2GFqpJrm
	 IMhrgoyq8oYyusYz+OMqJsoPTqjsegFCzYgLel7BLNyd+t8D3hPNI69d9FlbAxEUzPv4h
	 r7P7vTsA7f41TIMvVWQxwE/hiq+XXjdfvQNU2uMqCkmoG3o3+cWgdIhmGNsw7w5Mndw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hanafjedle.net;
	spf=pass smtp.mailfrom=hanafjedle.net;
	dkim=pass header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=eZxywtP1;
	arc=none smtp.remote-ip=74.125.230.68
Received: from mail-lr2-f4.google.com (mail-lr2-f4.google.com [74.125.230.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0241C606A32F
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 16:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0241C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=eZxywtP1
Received: by mail-lr2-f4.google.com with SMTP id 38308e7fff4ca-3b5e4e56dceso18687101fa.1
        for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 08:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hanafjedle.net; s=google; t=1797699471; x=1798304271; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:date:message-id
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PdyhwZDInlTB2ei6wxPXFF/p1Ny/7ZNUV+1lbgvl8ng=;
        b=eZxywtP1Q7IbkxtzZ26kaMz9WnWPiUhbH/NUz7/iMaqGu8LwDm1AsP1hKyM4GfcN6L
         WySroPqLJqqYFIqbfGJdgKcOl00Blr88w0kxLl0jpPYRhtGyW7fxFY+lnIPUne0SXXNu
         lzAJn/MSMOiWv8HKZMvbp4Kk63IbpqjNvQYzo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797699471; x=1798304271;
        h=mime-version:content-transfer-encoding:content-type:date:message-id
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PdyhwZDInlTB2ei6wxPXFF/p1Ny/7ZNUV+1lbgvl8ng=;
        b=uWBTz7/tioCwQ+y/ENDeWo4zdMIPcQ2vtylG8GxW7aOfHICwRr8vX07IxjRCB3h1q+
         dNjBeSHSXtvkb8tuHDmuyJmrJFccDo84Gnktrgl1BGS8B42BuoOVuGfiTAdOtn7RAVNB
         gvYrlATRq34njMqAUTjCJWNgfa/QH1qmXxTr6Jffz8PSvpfi9kGu7fH7DCsajQzeYWV2
         Zvw081XVvahbPLHAZ3boH6ScVsYmvXEOF+kf64CgtXK5bXyzoxpw7XngAbj7W0FGmavd
         GE7hKbGnL/8NM0TcelJuacxjnjfW0FHkHCaIK0PPRk8Hrb40jt7cjeCI5+3cvhp+G7Vf
         Lv7w==
X-Gm-Message-State: AB4q+uGzr/NN5j2qCLmiTxX1CHggGI6ejBZAlNaMa32IBpDL/4MfoHqt
	zEpshsJfmgq5a1Bh5D+EJoH5SY8hXdMR1bM9ZkwbsYVj1IpcPZuPxA2RrUKhHa/lEZutHq1ulEv
	qV4U9K//Y3aCN
X-Gm-Gg: AZFdTZcKsO3Up00VtEf+ThiHSSE8Pk+NqouQ79uE5BExhDXFm+kr7vGSbChSX+5Fu4w
	uHTI02iXL2VFOHP4emk4OmEBospfL1nn1Y7HyvYqecqxm39Ix7GQOUgGUcj4ZpoWpltoAuMxn7V
	up1XShu2I4PB28YqRqrX7476uxTCUp2C2kXqaXneOUbb9+HjzIDWK78VrgjogWBe25uv0/rlny+
	RaJLA3tRC4VEbKxYG9EjpRYGFNQX+LDprm+OjBZTeMRrWYq7oHTOWWc9yeZ94km73sstO19jAsV
	ZpSmTNdoXaUvxZjlzCYsWMF2JUwKZ+tt97+Z7z3w/9SNAcO8zvGcNCfoJ/D36OmckgepzcreeJO
	/+3tnQsCVG1jHQyO1LKnqpLSKgrUy5+ENpecB5EfIWLP9Nw5oPzRFN4vm5rON8VVg54zZQWuXZk
	j/yzDfmqGeBwucqfSV+Z7L9waFJ5XqsbICjhSOtAKV5Tk4XP4rBKp5rllScZcmqB+JtkvZtcnLk
	udWf0H9srp2fO1buJQVaSs+qljJb+/k4IGr6OW9HvAUPoQSej4qPZzy8TTg8XQpCGp60xvPqMlP
	OjpdvIdjYshv1/XHDLQIaPeGIyxwI+XlPaYe8TYHvuZD8A0yb8NwiyIsOYvf+xQ7F1hocfmCDl9
	SaT+0vYJFxEfed9zvk2h1u1UQvqs23wJ0thctEu6z/iex+ihYGPhj01ZpmcJ4E7bW1CNdeLKxPi
	eyFoW4vGTehQ==
X-Received: by 2002:a05:651c:a153:b0:3b8:1966:1f6d with SMTP id 38308e7fff4ca-3be730eaffdmr4641271fa.27.1797699470709;
        Sat, 19 Dec 2026 08:57:50 -0800 (PST)
Received: from [127.0.1.1] (59.92-221-47.customer.lyse.net. [92.221.47.59])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada2058sm6239521fa.9.2026.12.19.08.57.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:57:50 -0800 (PST)
From: =?utf-8?q?Asbj=C3=B8rn?= Enge <asbjorn@hanafjedle.net>
To: Guido =?utf-8?q?G=C3=BCnther?= <agx@sigxcpu.org>
Cc:
 linux-bluetooth@vger.kernel.org, Jan-Michael Brummer <jan.brummer@tabos.org>
Subject: Re: [PATCH BlueZ 0/5] avrcp: Cover Art in the target role
In-Reply-To: <ayZm2EuX9pG2uqG2@quark2.heme.sigxcpu.org>
References: <20261216133826.4013638-1-asbjorn@hanafjedle.net>
 <ayZm2EuX9pG2uqG2@quark2.heme.sigxcpu.org>
Message-ID: <179769946963.7990.4950083453497215443@hanafjedle.net>
Date: Sat, 19 Dec 2026 17:57:49 +0100
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Guido,

Guido G=C3=BCnther wrote:
> Isn't there overlap with what
> https://lore.kernel.org/all/20261009134924.122040-1-jan.brummer@tabos.org/#t
> does (which is at a v4 already)?

Yes, there is, thanks for pointing it out; I hadn't seen Jan-Michael's
series. Both add the BIP responder for Cover Art in the target role:
mine runs it inside bluetoothd, his as an obexd plugin, which is likely
the better place for it since obexd already has the OBEX and BIP parts.

So I withdraw "avrcp: Cover Art in the target role" (v1 and v2), and
will test Jan-Michael's series on our side instead (a Linux phone with a
Tesla and AirPods as controllers).

Jan-Michael, two things came up in the review of mine that may apply to
yours as well:

- A BIP connection should only be accepted from a device whose AVRCP
  control connection is up and authorized, not from any paired device:
  otherwise an untrusted peer can fetch the cover art without the
  service being authorized.

- GetLinkedThumbnail has to return a 200*200 JPEG: serving the native
  image as the thumbnail when it is larger (and advertising a variant
  that is never generated) gives the controller the wrong image. Mine
  ended up serving the thumbnail only when the image is 200*200 JPEG and
  rejecting Image Descriptors asking for something else.

The fixes from the same work that went into the target (the
SetBrowsedPlayer response, keeping notifications when the same player is
addressed, and the browsing PDU length check) are already applied; the
byte order fix for Addressed Player Changed is still pending.

Thanks,
Asbj=C3=B8rn
