Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797260141;
	b=qi+s/nS1lWvYlI4WwjJ9dIqleEz7645nCoCrgmAPHlOoH0q5qPIxm7U8mN63etwC0J8M
	 selLqF73mt7AQIDepwNVbJMGcN73lWejfWRhw3h+lX9t85QUAx2EcY0WLdM2UYaeK6a6q
	 BddqMLonXK6IsTWbKqz5nlnsf1L8ZlJDzbqCE1ArP6gyRDl8Z8oQ/BBz38HDjkFg0ePDL
	 jfxzY3r5gQmabhmPMn1DQH9wp3ID6p7dyRl377SfVj0vc9LWc55YS0M/yuBqr3M6LRQSA
	 /JhYpWmxfQRoMMuWfjfoF1lVoAWz2HkVo+8Luhb6zF8lWA8gk8CqQUggNG0k+UGLALA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=GJxty6wkS4emnmf3XZgfrjekaoTpAMY58q722USVg0E=;
	b=AHxQHMWfWdtCTXqBMMNeJQZ9Bhnd9EfryEf9xGaDicitahNADpwO5ztjoevp/M/+/+lN
	 O/4bYMrF+TdoQJiH38XpCGIP03CsQPVSPwt+iJAiB0GetIs2tp3qDaSTPqtVQ224yzzxn
	 WE3mZdNC+H/vxEFyv2ZU0SR2TXaWjwbgXKGbpC5SSdYUotATx95JD0rEm5aI+jXcrbbfZ
	 a3AiCOgMQXlkcG/xU9Pxv/s2JLf2j8g3kYh0w6tP4/cpaRxixv1+SLrQBh02XUdBgb8t7
	 22cXTYd1AeykXyVcJ9MOUq8gF48NM2eMssZqhzrCko/ZpijvoesTM4enQUzfHflSCTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bMuP/6lI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEA0F606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 14:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEA0F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bMuP/6lI
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b5c0d8a835so28174897b3.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 06:55:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797260140; cv=none;
        d=google.com; s=arc-20260327;
        b=UK8JeXHmG32cARkOpyIO93mO0GLxP3f7P4WbbKAQMDMXD6UO/Yt/E0qOMk7UQG2gsh
         FRJ7s/Ha6Y6ZpGmlmP2FGMaBjBHwS8FfWMAHwO5DrBA5qH7Br/kjizzyq802LckWbkdp
         cEv8JTQvVaTABoV2Ao5b8cxRVks5kLJRr5zL6Xm0F2+uG9IdeS1wTUy3Ox3tEwpxz1CK
         LDaD+9UqKQF3EA+qjGAnh74YLkc32rbWC5ZsScgtn4qlBqLRfHz9OkaRgTybrixEW0ne
         sptssen0QEqYPVNDvHZp0JqoisE1xiXgQt1wZcQ3yLmo5A9Bn5BlZ0fqMScHSkE9PCQj
         xhLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GJxty6wkS4emnmf3XZgfrjekaoTpAMY58q722USVg0E=;
        fh=cD3f2YF7ZlgVTlWV0WuOmx13FlTP8qyY8CAtxoSi25o=;
        b=TcaiRRpd1yc4Z7GwvWYpifWm5sIwB48gH8X6yUoAuGegMY953DeuxAvevi7vSEpDPo
         Klg69vxSfZib7TvO3iuDImqP+ibojQMsO2Bp3u1u+iTSGjpyL8l41GaUKxX1uSgjGQAA
         7wIRHb3AkPbEVe/wl2ieFVn8U3wzjFnh7xcRgWrOFntaC5II0qCVJ8N2yfMtfSPopPqx
         xMa+vfWDZ5zK4jjTDn4vUsrEu2YS9c+YS+Cei6LOK/ZpWmojpCb4QIL/k0rQsL54jKuK
         1lGFpqBLMgf9E+pSPa0bUhUxpaPAGHqkUCdyz2S17ANHPi6DmEBDricg1xujXntKNBVI
         cWtw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797260140; x=1797864940; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GJxty6wkS4emnmf3XZgfrjekaoTpAMY58q722USVg0E=;
        b=bMuP/6lIDjJ+G4Yr2AqkgMBTyoszCgA40QeIAJhM0vd/R6wa8T0SGEW4S6SpkGOJxu
         9hL/LjdIZSQG6V8tsWisKRumm5gFvtGvjbsxAYVBHQv5d0kVfsiRhTawI0BVsckFwUn4
         hwjHL4liSb5HQ+g1X5FdSc1p+RA3ZMLmpopUBb/krI7nQGjj7RzsVeqJ/BcG6mfM6p7k
         x08At6/zw8Gk6WLkBjf6itPq3+atCge6GGqoNicFburdbCIbmO7qePyURHHmyYZrPqmb
         3Dcss0BjCdSy7zDFyD7arw/gRgsog9NHbqTyWEMcIXWqdaeL9X72//dye27oLhvLqD8p
         s9DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260140; x=1797864940;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GJxty6wkS4emnmf3XZgfrjekaoTpAMY58q722USVg0E=;
        b=SCmcr0L+Wrq00+0J6LPlW7ebFo7pL4T258m3coH90mN+d2tKOAkXdAkKAGf1pkqSfp
         282jx8q4QcTbQDriP6MyKE68lTl6w2oryWfugsoJ5BmJddGLazMQlTRbHPXI/c6coAyo
         X6UeOi00yRh+zZCNhfrmWwJpW+RTBGr/ysfBP9SdufS1SzO2pFzotzI46SsXJ4lxTzqm
         ny7oS2HrmH78ZUU3360LNsdnd0DyAnDUGxqRZgre1k8WFeNSMTXARvtkWH1DBym6xJls
         1WVdg+MQ9NBjAhbpTF735O87NWoeBBYVorC4NwPAlznIeHRNZbjNfXLRTVGfJj/N2Zrs
         r93g==
X-Gm-Message-State: AB4q+uE/vJ70VrxsZiS2RyLGZcf6pSi3Ijt8AlT62drNQBItCCzRftg7
	/iU2oIZAv2guHNrSEOjOkq0mWNsq0HHxal5T3MlY2qWSbaf4DSiWSYGM4NVgxLr94QKCMNjByf8
	fguDBH5vvGfkrUFHAHlvZ6ELvOiuKV5c=
X-Gm-Gg: AZFdTZdsgrOsF2+5n5ToaPmwevxmZWThUveJ20XnO8Vbl3sEA1ejCNa0EdUt6MpDZco
	vw48cDqUt8SwTr1d85taJG4j7l9ZECKwr5LKX9zspVP4pwiS+44Qu8jsbIrttxEB/V2/PvGIEbc
	aWS73qJTo2rOb9hJ+Tyvlc8VJvTlCJx9Vk7Nll32RV20h9RqhK1NwemmD0uMS0SRA0gQiGywv/R
	XI9wOPJjsukQg4MwsNddksOwIrB2QbzBXof+MLdfgiMx+gxZrsqCKtnd7auAlZVpG2WDW/gZ9bF
	5Q09YLrBsVyR3TzTS8uy8zuPNrmQKSXH51ksiG2t5Zo/9ErK+GOVmHL7qEP0VjCkj0kAFGHpXta
	oG9MDZbc7HPi6xHAG/+5JSGKNPp51+EG99iuryVodP4huhQAhioB4uAUzLI83Sup1zMM6rmJsIs
	Tv+uIY9pceQu+sFafqzexQVTdiOo1FRsc8aX1Vi2UACOakhCElOtEFh39hUBw=
X-Received: by 2002:a05:690e:1444:b0:67d:9d2b:91c7 with SMTP id
 956f58d0204a3-680644cadcbmr3787564d50.54.1797260139819; Mon, 14 Dec 2026
 06:55:39 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211062837.22768-1-cochcoder@proton.me> <cover.1797037665.git.cochcoder@proton.me>
 <8d9189b77a33ba6c0f5554979bb497c262312bcb.1797037665.git.cochcoder@proton.me>
In-Reply-To: <8d9189b77a33ba6c0f5554979bb497c262312bcb.1797037665.git.cochcoder@proton.me>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Mon, 14 Dec 2026 09:55:27 -0500
X-Gm-Features: Aa3M54pk7tot7Siuyj8lzlGVSQ9ISjoLGc3RIb7phc8NsGN40K21L_CfwjWAfYY
Message-ID: <CABBYNZJ6TwZ_b-coZF1v1YAydF3ECnpGxw_nzfjOAeTwB+F0zQ@mail.gmail.com>
Subject: Re: [RFC PATCH BlueZ v2 2/2] profiles/audio: Request LE 2M PHY when
 ASHA attaches
To: Kyle Pepper <cochcoder@proton.me>
Cc: linux-bluetooth@vger.kernel.org, Andrea Mastellone <artu72@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Kyle,

On Fri, Dec 11, 2026 at 10:51=E2=80=AFPM Kyle Pepper <cochcoder@proton.me> =
wrote:
>
> Request LE 2M in both directions on the ATT socket at ASHA attach so
> the controller can start PHY negotiation before the audio CoC opens.
>
> A cached reconnect can attach before GATT is ready. If the first ATT
> request fails, retry at GATT readiness while the audio CoC is closed.
> Keep the existing CoC request when ATT could not submit the preference.
>
> PHY negotiation is asynchronous. Leave START timing unchanged.
>
> Assisted-by: Codex:gpt-6.2-sol
> ---
>  profiles/audio/asha.c | 50 ++++++++++++++++++++++++++++++++-----------
>  1 file changed, 38 insertions(+), 12 deletions(-)
>
> diff --git a/profiles/audio/asha.c b/profiles/audio/asha.c
> index 8a118e3aa..0d8c81d3d 100644
> --- a/profiles/audio/asha.c
> +++ b/profiles/audio/asha.c
> @@ -66,6 +66,7 @@ struct bt_asha_device {
>
>         unsigned int resume_id;
>         unsigned int gatt_ready_id;
> +       bool att_phy_requested;
>  };
>
>  static void asha_request_interval(struct bt_asha_device *dev)
> @@ -77,14 +78,36 @@ static void asha_request_interval(struct bt_asha_devi=
ce *dev)
>                         0x0064 /* 1s timeout */);
>  }
>
> +static bool asha_request_att_phy(struct bt_asha_device *dev)
> +{
> +       struct bt_att *att =3D bt_gatt_client_get_att(dev->asha->client);
> +       uint32_t phys =3D BT_PHY_LE_2M_TX | BT_PHY_LE_2M_RX;
> +       int fd =3D bt_att_get_fd(att);
> +
> +       if (fd < 0)
> +               return false;
> +
> +       if (setsockopt(fd, SOL_BLUETOOTH, BT_PHY, &phys, sizeof(phys)) < =
0) {
> +               DBG("Could not request LE 2M on ATT: %s", strerror(errno)=
);
> +               return false;
> +       }
> +
> +       return true;
> +}
> +
>  static void asha_gatt_ready(bool success, uint8_t att_ecode, void *user_=
data)
>  {
>         struct bt_asha_device *dev =3D user_data;
>
>         dev->gatt_ready_id =3D 0;
>
> -       if (success)
> -               asha_request_interval(dev);
> +       if (!success)
> +               return;
> +
> +       if (!dev->att_phy_requested && !dev->io)
> +               dev->att_phy_requested =3D asha_request_att_phy(dev);
> +
> +       asha_request_interval(dev);
>  }
>
>  static void asha_cancel_gatt_ready(struct bt_asha_device *dev)
> @@ -138,8 +161,6 @@ static void connect_cb(GIOChannel *io, GError *err, g=
pointer user_data)
>         struct connect_data *conn_data =3D user_data;
>         struct bt_asha_device *asha_dev =3D conn_data->asha_dev;
>         GError *gerr =3D NULL;
> -       uint32_t phys;
> -       int fd;
>
>         if (err) {
>                 error("%s", err->message);
> @@ -157,14 +178,17 @@ static void connect_cb(GIOChannel *io, GError *err,=
 gpointer user_data)
>                 g_error_free(gerr);
>         }
>
> -       /*
> -        * Allow LE 2M with LE 1M fallback. Older kernels may lack BT_PHY=
.
> -        */
> -       phys =3D BT_PHY_LE_1M_TX | BT_PHY_LE_1M_RX |
> -                       BT_PHY_LE_2M_TX | BT_PHY_LE_2M_RX;
> -       fd =3D g_io_channel_unix_get_fd(io);
> -       if (setsockopt(fd, SOL_BLUETOOTH, BT_PHY, &phys, sizeof(phys)) < =
0)
> -               DBG("Could not set LE 2M PHY preference: %s", strerror(er=
rno));
> +       /* Fall back to the CoC if ATT did not accept the request. */
> +       if (!asha_dev->att_phy_requested) {
> +               int fd =3D g_io_channel_unix_get_fd(io);
> +               uint32_t phys =3D BT_PHY_LE_1M_TX | BT_PHY_LE_1M_RX |
> +                               BT_PHY_LE_2M_TX | BT_PHY_LE_2M_RX;
> +
> +               if (setsockopt(fd, SOL_BLUETOOTH, BT_PHY, &phys,
> +                                                       sizeof(phys)) < 0=
)
> +                       DBG("Could not set CoC PHY preference: %s",
> +                                                       strerror(errno));
> +       }

It makes no difference which socket you apply, the BT_PHY is ACL wide
so it affects all channels using it, that said perhaps we should
automatically requests 2M if supported so this tells me that something
is either broken with the likes of HCI_OP_LE_SET_DEFAULT_PHY send by
the kernel or the controller simply doesn't honour it thus you have to
request it again via HCI_OP_LE_SET_PHY? Also this doesn't force 2M
since you are enabling 1M as well the HCI_EV_LE_PHY_UPDATE_COMPLETE
may come back with only 1M, and btw I think we would like to have HDT
enabled and I don't think a profile has any bussiness doing the
request manually like this, like I said this applies to ACL so all
profiles are affected.

>
>         asha_dev->io =3D io;
>
> @@ -529,6 +553,8 @@ static int asha_source_accept(struct btd_service *ser=
vice)
>                 return -1;
>         }
>
> +       asha_dev->att_phy_requested =3D asha_request_att_phy(asha_dev);
> +
>         /* Cached services can be accepted before discovery finishes. */
>         client =3D asha_dev->asha->client;
>         if (bt_gatt_client_is_ready(client))
> --
> 2.56.1
>
>


--=20
Luiz Augusto von Dentz
