Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002091;
	b=wT5ENZfsNkw0C/uKWATi8V76ebGNdhD/4R36/5MxEAiYbeyU2MS4LDvc5qmSWGSceBIw
	 CPVXr8gi8GLW8LAq++99VSVV/iasFQvKXTZ5Kunpwv4tZE3mPUdDSyve6fwmU7uzOx/mb
	 PJbbJJQpXbUOUZL9g87oDfNqCne4SwPBDBN+vTHbbfPbRiEW6P/i1Co10JisBwtofJF4r
	 1+iBYVtIlL9qqPWbsP4dcDQD8RvOzbhlA6sclJoJ2MDDIthECqHMignV/RKzQr9969qJk
	 RlPhQ4FiCqhYV4URG4d5hR/lgiQCyZKE6EwmUhQ7rzgr4OXxDmO59GjxVsqb/rE3s4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Q7F8LQUjdDoLkOASIttd8wX1GHxtRjDcN4cHUjJEYAc=;
	b=A+qwOezqhzx3S7pXMAV6Xr0w2peY0XbdM84IQdDVfHl+Wtj0pys8UShle1vGBr0+BRoQ
	 K/+XDEgPNoZD/CZWWBN7jMM3rgd6ned5THa28QrA0j/nE/aioXGO+kjGPdeAzEdi0Raho
	 Uilj/G6GsX4Ss97HYVC7cAr8Nbrjj9zES6ilZVPFyI0N3l9q5fwoDyXW+iUGv6+zmBUli
	 cVJAbWxy30T1PFzh4r5Y+9AWeRYe/q4+hnxF98JiGyBmQZhN/IUDktigASrbuSRUsI5uk
	 OeoN0AXxwl3k2sgy+oY4lO/Huz0mb9WtZsf8GzZ52QgdAdc59Gm6smP9JeF6Xc7tUfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HWZlGeIZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9902E606A327
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 15:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9902E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HWZlGeIZ
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b6fc6923f7so9070977b3.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 07:14:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002089; cv=none;
        d=google.com; s=arc-20260327;
        b=mptxHSXA0YCFEwVr7CHC/rk5ow+ExxnxXQO1E8m2Abc2I50DtKwilD8L+FecoYkAga
         2TbjR9sHBtE3xqeGKRog+G9xWV9tAa9OZn2EYvYzwG8CxUauxQibJrPIXA7g6q67YGyp
         ogdtA+OYvIYhT3ViUE6t5BlxcMqxljheL8xawv6/Jz1cWwanGAGJwv1QBUy0JmL0142p
         JiKzaoHFrwFZT/3VZiPZLLE03Fa8d/0AkN/EVDYkbcQ+3FAYKjyG1DKJrMJyJ0mmnIXb
         QyuBYu+HVeEDxByK3UJBj8a175mFDBmIbmB2zEOTsq5nVeGC0n/kVwEUgsKbDkQtXHsv
         fW3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Q7F8LQUjdDoLkOASIttd8wX1GHxtRjDcN4cHUjJEYAc=;
        fh=doZuXBblhVX6jAgcMxiagvZvA5+GO4Jqt2Ux/HNdOc4=;
        b=LFSmHZacAEf2LT0O6etp930kxGoilKACix8NAnVH0BOHlKietRbmJYjyfBiylkSvHn
         0lGRGLJZLp9UlRV45NXPTGGl+g7M88c2h1FPC1zDhkBZ/ir/QX+X/meuwO2lJeX8jWSs
         LoDSU6Q4TuMK72LmBs8mu7RB0zrfoS+hBZv2gbav2Y0co6Prqrdi8OlM5WBWaX/3WdLj
         nntGhhZa/BxWMcco7gFAuWzMk+Ai4P781LYppnKpuIxmM1Ti+EQF/rG0Op7UVv2OHPz5
         lNvT6ws+85vJNpHcjphyUIJIP30QKRBTIX4gvfM91VcfNld5CdhK+C7lgN03j1UZqWTq
         OoZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002089; x=1797606889; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q7F8LQUjdDoLkOASIttd8wX1GHxtRjDcN4cHUjJEYAc=;
        b=HWZlGeIZIwF3fVo43fdOdJdHU/tSHhyU5Oa6MtOBj/oU6dlvrsGr00uS0VtEy1tfDl
         IUFUAw3O1PaQ5aHJsPVURIi9BchqngB2VfFUJ0YV0B/Aq7u3hTpJ8TP3RXKufGVa12GP
         4TwrKOND2Go2yS5fnUJ/N/SVfbFZP7Jdc5w1kTxRzpP70UTISFYAJ9oLPsP8UCND5m92
         YV1QA6faXZg2qFyRUlE2Qr+F0SdHBSP1MpK6PJiD49dQBGOj7JoWUXdn3cOx11jFRSUD
         YRlQXZX6BUWgnASkdtAHsLZqBvWznTMLcv9u7rXrL0ufwMq5V2k3CakJH3LgfAD2J+BZ
         xztA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002089; x=1797606889;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q7F8LQUjdDoLkOASIttd8wX1GHxtRjDcN4cHUjJEYAc=;
        b=k9aAX+0AB0Y6O9kiI6JXT3slbDTGFx0tqE0zMRboquE3TwVfk02ScTbl1gber/se/D
         ZCBTHPvY9VMt5UVSXnodYuF0XP8NNuvcyZ9Z+G6iyIJsAodFryyNoQ46hx7fdiq9SQLt
         2PL6PkItMemdc2Uca7i7yY2jy8a1/s/+yxCxSF9Yh43YvDujfULhidUit/r29CQASt9O
         /OZ/ZuKlnpgVa6qteWJeNuPmnHJUBY7qrgTggSE8nnresT1At10+woOslF8E4URG8nkW
         ECoj2mo0B11Nz5a62z4a1rLMgpggZ0Jc8wiIORoeswMq3cK839oPYjcW+KnsgNEMEXWf
         Lqpw==
X-Forwarded-Encrypted: i=1; AL+hErEVTYbL3EP1+te7pdHDsDWCMzUQ2LCQ8S0p4QyzYH1RgxAforSdrTRtUe3ZKCBT7XC6xoHk2vTfizpR0bcCS4M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHq7QoSdZO7EW/isDtmSYVBjmJrX8IClLmLCR19tL2rGcLInBFO
	0t+tJVeSyZUAb7uLVsTTVqAB3zw7klMt0ZeMfNJxWAveyNIPFuK0ziTWnxRsuKnvwk4sGARzCn0
	WJRT+P/646RUCb6qLXGfDauaUzI8eyc0j34M0
X-Gm-Gg: AZFdTZdTVnmNhKvv+CQPvz12XqMNj3jOygDboUsnqoyoJbBe9MG18pCid9stWbuQiZU
	P5lmQvD1MNh3IoFJ4hEg5fijkH02YfdBNGGKzo6p+7vc1yqDl5AhJrrIeXcjO8UO97c8wzkKCtj
	UAVZIiyz8Ss1XhzgjBDNFUJwUetnEbDRnBBP6pk07rvKdHY+lS2pJzjCOzssZH5O9rFH0COI2mY
	7t8aqGbpnJjUPwpPVunMwlkYjMwvbxP9LSk5R8Uqm1QtulMiLJOvYU4buSsOVhmvudVqAlTAOBm
	Esk4/sWDWZJ315Vl9Buzu9bNGBT7qFh0QwWjpihRQ7e6hVKrhGTi9kBcSzQ7xVYo7uKZLKAlgmc
	8LrwzzOvLEQRx/j3fzWLGF0IOAYhKQKA64oCoDEMFIBqVOQNFiP+eiC9FjzhMv9HMdapeWKxmYg
	U78k+r0dlZ4Faq7jK8XCw7+0PUkB0WnREJLME/oPO8VfnvqD3hASBkIQhW
X-Received: by 2002:a05:690c:7283:b0:8b7:6073:212b with SMTP id
 00721157ae682-8b76073322emr16907127b3.29.1797002089286; Fri, 11 Dec 2026
 07:14:49 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209172216.3169356-1-luiz.dentz@gmail.com> <8f2f00da-fe00-472c-8320-3a794e96be92@redhat.com>
In-Reply-To: <8f2f00da-fe00-472c-8320-3a794e96be92@redhat.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Fri, 11 Dec 2026 10:14:36 -0500
X-Gm-Features: Aa3M54q0g8ietqouDtPQEg0e8s3gy9w2s1tOqa0X-1K5B2ndqb21fB4Bfg7R8TI
Message-ID: <CABBYNZLDZiNu0mmYgwhKVPDTo7zz4ULO=5uRUQLh8tsCyGaq5Q@mail.gmail.com>
Subject: Re: [GIT PULL] bluetooth-next 2026-12-09
To: Paolo Abeni <pabeni@redhat.com>
Cc: davem@davemloft.net, kuba@kernel.org, linux-bluetooth@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paolo,

On Fri, Dec 11, 2026 at 6:23=E2=80=AFAM Paolo Abeni <pabeni@redhat.com> wro=
te:
>
> On 12/9/26 18:22, Luiz Augusto von Dentz wrote:
> > The following changes since commit 77bc0f253ff9fe1656f6e0fe9e9f5d3da91f=
af60:
> >
> >    Bluetooth: RFCOMM: serialize RFCOMM_CONNINFO dlc->session dereferenc=
e (2026-11-24 11:54:40 -0500)
> >
> > are available in the Git repository at:
> >
> >    git://git.kernel.org/pub/scm/linux/kernel/git/bluetooth/bluetooth-ne=
xt.git tags/for-net-next-2026-12-09
> >
> > for you to fetch changes up to 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845=
:
> >
> >    Bluetooth: L2CAP: Keep credits from completing security upgrades (20=
26-12-09 12:11:10 -0500)
> >
> > ----------------------------------------------------------------
> This conflicts WRT the current net-next; my resolution would be as follow
> Could you please double check it?
>
> Thanks!
>
> Paolo
> ---
> diff --cc drivers/bluetooth/hci_qca.c
> index 158f294c1890,f695fe3c70e7..492db07b967b
> --- a/drivers/bluetooth/hci_qca.c
> +++ b/drivers/bluetooth/hci_qca.c
> @@@ -2436,9 -2500,9 +2500,9 @@@ static int qca_serdev_probe(struct serd
>         struct hci_dev *hdev;
>         const struct qca_device_data *data;
>         int err;
> -       bool power_ctrl_enabled =3D true;
> +       bool bt_en_available =3D true;
>
>   -     qcadev =3D devm_kzalloc(&serdev->dev, sizeof(*qcadev), GFP_KERNEL=
);
>   +     qcadev =3D devm_kzalloc_obj(&serdev->dev, *qcadev);
>         if (!qcadev)
>                 return -ENOMEM;

Hmm, I don't have this change in either the bluetooth-next or
bluetooth branches. Did something land on net-next directly? Anyway
the changes above looks correct, we do have bt_en_available and
power_ctrl_enabled has been removed, it is the devm_kzalloc_obj that
seems to be new.

--=20
Luiz Augusto von Dentz
