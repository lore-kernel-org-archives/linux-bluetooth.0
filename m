Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980923;
	b=je1oGZz9Vo7WUTsJTJ8HAMC2PhaQNJrM5E/rpWfhgMMLwIvVK5S7PxcYVErsSRBiAhuk
	 /4tNNUDsltZlwBs4sLAs7hBMZ+xvnX5WTrce0eq8hZUt9xqT2XEov8zYQOFxn2NrlDxKF
	 Bue8BbkqOZW021zY0eIv/hyLEP5UKC+VjO4Zm9bhMq1Yr9QZxMFEJGqLT2knq+h8pfn3O
	 XgFCuf7S2DZH8Kr1tg6l7peSqatQfeFsgb64Rkjg2J9dOuawtxi+lD43tZ+3PizkV6di+
	 rq9Bu6hY4wyfBxurrnbJx6SNA1ih6I64tVUFonDy7qPzcUwVSyA7BD3k8QkxYAvz5ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=6dH3LHR4OY//C9UicWlCla8Ib3vt7HVNK/KBGKf4F5E=;
	b=AT/yfsLzcckTQ19SpoKfpiOKpvXN6neHH/hwQSlQT21aGDkBbwpvV/oeHBsr6w3NygPV
	 hDti8Dkjc0F4mARoPBWrrkdavZCGSFtO6xzl6cgQFOWCnY78bu/BPpsPi6Y8QBDA27Ii/
	 /1yqkSlcDqeJ8uTIV15uhK+d0EsSdl5kogbmvcQAVGhhNkVSIzZJjv8DHY0RiVIqvpD8U
	 wS7k3HR+WvYuRDb7CH3l1FrE94Y/m5cGE9q4lbRkUb6/pCzGYdby4tluSnQeyL9TxNbya
	 y/A6nQbeCEXUjq9hb6Oov9an6dwyubyqwK5HuZsu7ryFAJ6zwmjVc+JVJidW4PooJww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Mx+8tP/S";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0726606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 09:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0726606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mx+8tP/S
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso153796f8f.2
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 01:22:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980921; x=1797585721; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6dH3LHR4OY//C9UicWlCla8Ib3vt7HVNK/KBGKf4F5E=;
        b=Mx+8tP/S3uyQqWKNRxmJ7bkyBS5PFuDy4oj/WpxGhzRx2IW2rvmtI5Hh9JkHrS7Osw
         asDFSWnf7yqfg0T2s9H/wV9qoNNuxnR/hLiOhmLaMMNLm9vCrv8BbincmbR6qn0F42ls
         XNwPCSWmUUAxjaEQFBjmpBATMh0C1UGM+nkKMi507a9H5zHuX93kfc0x+MzlyqFxtDiC
         ar798UsAyVq7L3BqV8g6i2R3g0yLrDPafH/jklWV+yGpBUtfDYFEe1QxzoHXas8jMA09
         mpn4IT1qpodIu5vnwBUwtrsPTkRvshi9sJm6pgXjWsctb/OG+RX12d61K2PGqIZYmZq9
         tbdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980921; x=1797585721;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6dH3LHR4OY//C9UicWlCla8Ib3vt7HVNK/KBGKf4F5E=;
        b=MRvoREPtsaz0yMwkXzbbyzUVnbQ2xUcm0//2yMRhYSax42Z4ILLXMqEg9sel+IwD8L
         PTvDkwOyCoeQPdlGrAiylVE/K3eCKMxU6DuS+qUtL8SDanB5J0HYI7NE+V4a4OPhLnri
         gO9eT+Te91eOfjBoMPoj6vb9tpr+NWYCrCM9m76XwoqZXkypkT2sK8pm7lZ2DsrcZ2jz
         NvpN0LpR74VC5SGs5QDF8SJF1z9ztaoDpR7lZMoY/8skXlV9uccCZxlN1GXN6WXKIvhc
         /gJx43ey/pxoAu4B1ZPV+pm5I/D//RRMeesCvZokzFDigat2H5Uydl05Rj1br1BJy5Bl
         RMzg==
X-Forwarded-Encrypted: i=1; AL+hErE82+EFCvGkRUEKUwA0WgGz9oVjsfQh51r9fBRaR8PrQtB3slBV7HRBBPC6k2RNZ4drz41kxgEOIFDcFl8fs7M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHod7hW4+nXosTZiY4sQ36S5J6u3oOokrvFQwIpN+d7XWiMMfl3
	DxZNbx+glgT9IwE6+GB42WJ22Tv23IFOXgMH9wzvwfXmd996Iz9fg+ji
X-Gm-Gg: AZFdTZc1JjBUmM28/PQjrzUd1S6ZlUE8IEWdxHA6/YZIYKxeqgUJ54ZwnPJ/3fTVKWE
	aWVs6ZX2SYXRvkH+Dnk1GbJ2sga946pfnMIjQXWdg9SWM84SsWHf2N8SvCmLXv7x0nDz6MFhO/w
	2mOEWKIlXZaPa7DzQRD7NWUV6kXGmzn9SSSY9y/Ea+NmNM0F/r1dw4s7umWcROAPWEfgNmQB6gI
	E2324NPsh6bgAdGSDZHjj2bq6MigRTySwWv3zZkr9FClqcHcoddB8URGXhmHm0Y76ThVBvPIAPe
	kHdmyb3/mgBjFFAg1YJj8yV8T6PqAn6akR8KyWm9yO6TVYa8LKWmwq0dF5iemFKZgeawqa6jjBR
	9k8pxuC+5ZBlQVMoCKdkQ/NunZYyYw2zIjf9edzVZVNV++zIaZRcKICXxH4QgZpDMKGxRYTHD6K
	y7muXMaKcVkEJLNqiRD+GR7vdnOuiPm+QyBGW0J5ULH05hw+GlzWx+ZnnGfHEKcOdMFwVJSgR/x
	Uvc6Ww9N/klvMyuur3qidrzWiKW8gtoHErm8l/VpDfMHU1GphIgJf5y6Y2NWxaQn2iOpmXH7nPd
	5gmr5JRRx7yDfYvSQ3fwGOOtND7VEXf+AEKeXtodOhCsxDexSHWqX3t7ZLicwriCbk21MPi3eBg
	koeJGaqyD2qtDMffRZI+I4eFJgNHydQVASPbD5rovd/3Y
X-Received: by 2002:a05:6000:2c12:b0:4a5:a777:b5d5 with SMTP id ffacd0b85a97d-4e33e3b4d27mr3149216f8f.55.1796980921093;
        Fri, 11 Dec 2026 01:22:01 -0800 (PST)
Received: from ?IPv6:2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab? ([2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3ea11bea0sm1238396f8f.5.2026.12.11.01.21.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:21:59 -0800 (PST)
Message-ID: <bf283d795e1bfbf96f75fcea69783d30e29892bb.camel@gmail.com>
Subject: Re: [RFC PATCH BlueZ] profiles/audio: Request ASHA connection
 parameters at attach
From: Andrea Mastellone <artu72@gmail.com>
To: Kyle Pepper <cochcoder@proton.me>, linux-bluetooth@vger.kernel.org
Cc: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Date: Fri, 11 Dec 2026 10:21:58 +0100
In-Reply-To: <20261211062837.22768-1-cochcoder@proton.me>
References: <20261211062837.22768-1-cochcoder@proton.me>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-11 at 06:29 +0000, Kyle Pepper wrote:
> Request the streaming interval after ASHA attaches, before the audio
> client calls Acquire. This gives the controller time to settle the
> interval while the client prepares playback.
>=20
Hi Kyle,

Some data from my side (Nucleus 7 + Nucleus 8, Intel AX210).

My userspace tool already does this: whenever the processors are idle
with other parameters, it moves them back to 20 ms / latency 10, so
streams start with both links already at the streaming interval. That
has worked well here for the past week.

One detail that matters for this patch: the early request only holds
until the first stream ends. After a stream, both processors soon ask
again for their own idle parameters (30 ms, latency 5, 6 s timeout),
and the kernel accepts them. My tool has seen that about 150 times per
device since 7 Dec. So the request at Acquire is still needed for
every later stream, as you kept it. The early one mainly helps the
first stream after connecting, which is the one that failed on your
MediaTek.

On the 1M part, as I wrote in the PipeWire !3234 thread [1]: on the
AX210 I once forced my N8 to stay on LE 1M, and it dropped with 0x08
four times in 20 seconds as soon as streaming started, even with a CE
length of 3.75 ms. On 2M it was fine. Moving the update to attach
removes one trigger, but the link still has to be on 2M before audio
starts. Android requests 2M right after the GATT connection, together
with the connection parameters and the data length (OnGattConnected()
in hearing_aid.cc). In BlueZ that would mean setting BT_PHY at attach
as well, instead of after the CoC is connected.

[1]
https://gitlab.freedesktop.org/pipewire/pipewire/-/merge_requests/3234

Thanks,

Andrea
