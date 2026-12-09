Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796832820;
	b=J0eNxRldNZcJzPhp2uuB1qdlOoeYVnUgsXgNZa3UuA1SL9E4Vs7IQiq+/dj+PppakXyK
	 g0w726xyHRNXlRNuXjHZPKMuyoojpK/Jx0o3kcL6/pjDF36QRfYWXjDWFDIbNnhv4sq56
	 WN+b8VYlJilzR+XAHeoV4kmITQ9JBHD3A5K4sH4kogpki49w3DWANogYob4Pxg16NBBPR
	 0mvhXZg0XvSWsGXslZ69QMSKxLw65mh1/VMhX/Qr7ORBYRZP+iJXkxC/omXWvEU8sgzNC
	 3/p+A2VjWBLZnynDzOjPRG2xLr2xPPojRS9DMGDMr3K4GiNfJtxbm7YSFwQrdYzCqbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=4SMKuLKDHkwDrNBCvaDJiz5sGPdSNsE0ABhuE+DCEZU=;
	b=UVnjKU65SLC913YARx8ifE62TXdM/NSofafMfSRr4e8BUKRmshfJjDxBHZE56gpRXNcY
	 pmnvv7fdIm9QpYHXbP6mZp10JiR4SefRW5ucj2T79Of3dlk6exnNrRMPDlspjh041ftQ1
	 R5pHojM1na7NWUaJMTKuujDIOgfYIesqNuxbEMLWeuq3V/TIxfoRlxf5cwAtypwBfnQE3
	 5ZuhWrwn/FBcawvsHUi82yn/DmKAn9hMhLktdimJnaxEE7PzxtIyvRpW4pc0rsVCPSFVI
	 8shZdwBZpqOaV7hFIQD/qcBbisv96jCC/cJfiYU5YV4xO9CXma1Pob6cyAjx3iN9Jtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Da9IqFim;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F765606A330
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 16:13:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F765606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Da9IqFim
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b5e346b658so12454827b3.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 08:13:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796832819; cv=none;
        d=google.com; s=arc-20260327;
        b=bDZpepJhdnjBm68NA+TbcrBDz64ey7yzTXiPGQ0gf55+/H5mLLRYLTlCOHtLxjnnji
         hqGoWdcAFQ/Fqm/7lR8yOHnStKK3OyLz6ANSYt1ZGPYTuKkAjmNDplHgzxBa7kDAoklu
         7QKzTGmwZF0ktmHhVpku7v39oGGVESBmLoc2TOxPArCo19RnPip5b5QlB6om73aNQLPT
         VlHySoRMP6ZJ1NCkpDbbNG/HeYEbzQNIX+TT726urLew5MUaHSTpqS1s3u3OBiWu7+Md
         ELQM93CgTmfmnqWUlEaLdD1N74hadbFI+vW6PmLCac21yDusJkyeDPXQ4gDwf2EpqV5O
         2Y0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4SMKuLKDHkwDrNBCvaDJiz5sGPdSNsE0ABhuE+DCEZU=;
        fh=XJYgDvkETP4e4OXOI39kHnN3Aa9uPpApAZWb5/OMrns=;
        b=KCRjvfINiy9/QPKXs/rOwK4PhMLQNgIIoZ7Y9WjfzGvJzWpIk+ZC75mtear/AtC9M/
         fGHap0o3Wpy2Co0pgNtpuDPruBi2hBpAUhkWeYfEtT4qsJGqrQ7XV2XUhQiuSltxXW1+
         UEDnP8IEv5EDIxYi24HU3KnpQnWchhXFXnhezdHZ9vf5pAVbwocE9uA3vcQI/2tqGCQa
         +ksruOdjueRxXUIe7FJhJXgIIvVDOTT9vfUoL9Q67IC4sAnQr336qk35txDcYZKpnVwV
         NM14Yxs1GTua1C5TuWLe/XNzrppvs0ss+3XKeGsd3gY24EoDrvPlmuln42TQgs2+ft0y
         22Lw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796832819; x=1797437619; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4SMKuLKDHkwDrNBCvaDJiz5sGPdSNsE0ABhuE+DCEZU=;
        b=Da9IqFimxOQf0SZFYJxk5UdfvD9pltD0CNSv/n+ksv7T9nhN9ZRSxgksUEniY/97dR
         QvfHaSq89UHg09Zcru5Vg8jn36UNnaxW/0RaOOT3liiesvONzFKmV797uJoXD+97MgEc
         Ptaliy3hZkJOycISScdCAxFHQsU3TiX0sy7rubDyEnurvCjDyV257q6q2t4TjFUE9pHd
         hSflegDbFv/adLy/l0WHpywuZrZiri/lHSdgh+454kN+KxHhbuI7ncLpmmrgyUggdMuC
         ebSwQImYk9ppFVTHRd1Ts/An32pK7sKhuJHnGaFAzRnKuMIg9n1dzyIw8C1M4byklwiB
         Z08w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832819; x=1797437619;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4SMKuLKDHkwDrNBCvaDJiz5sGPdSNsE0ABhuE+DCEZU=;
        b=lYYguOBhlsLy0GjFK5gYFtd88bqOYexgELwtDjgj8JVpKTNj0aiBH3w0PuL6WKjQH9
         Pv92jdEha9ADSgQDgShUeft6k1R2Euir3zQB7EsGnFWLJymJiLgvQiO/ZomPzgCxSI/D
         zvGkd161lRUR/4K9slUXIke1jB1W7T/ExZLRoLWn7KRHFR4wRtJxcYcvVUsopy388Hqy
         rTsG3tqO4RLlNAzStcd9GUK/dDUFnVWNU7gTyhvhffBeE/cOnEvpO/HPgtaslTWlSziv
         Sj1ZAr9v5T83VxgNsZJH8wce6L0xn8YS8b6BMIyuOLWe85M3/w0TrQGIAIPLzJxSihVT
         KMVw==
X-Gm-Message-State: APuU4Z8YsZApWZdPjqyaZz8z7GYBys1KutRK978ku7xxs3YW8DLsObpQ
	U85JL67SCVeDQJnqQdpX0k8qeqs3i2llYG2GN0O2o/JiiqPR9n0tmYShjgPbhyd02+4lCoqnEvJ
	NhqI/RV+A/tebjxharSRNrk8pRSmDvU/GgvkJ/JA=
X-Gm-Gg: AZFdTZcJy4pdGDHzWn0pFFRujCGSjV7CKzyTGT6PsQ9za2aadt2bxp9zhKMwy8F1Okt
	+ZO7W1Vce/pkudqmKC9lGyf2i/Sqvd8V8OQi+PnApYg4e8F97ipR7g+A0smJKL0WOih5h48LprI
	8+fGPWP0vkoLOeJiBVKqlT2qrb5caerRTIlKx85RJbB2odWemiRH47AiVt4/HG3uvRRRipu/xHs
	Ms+2QtKnHVm2AEB3k65R/1jF6BEYaPkyZmSfz3ccPM1l+kHug3r/oXdslObtdXPOuEnNylLWK/L
	z3gU+dX/aobMQYGWV3z+5g6whnJk+2/UtpBlMTzsEwHZ36i1o2/w5xPdi+/vzJ7CTPdNCAnAcXA
	bviP5Hxe8F3PjnJCCf9dPSSFwKWWT3HJ2zJ/2/Ih+AYs8HJUvj5P7Bo5NGJJ9+DahAzcGYf3jSu
	9YDLQtNQgK533tzm4naN/CZubZJOrBky9bwL7suG4i9k+n+K+Tcdu/iikJNNM=
X-Received: by 2002:a05:690c:ec3:b0:8b3:3956:6f7e with SMTP id
 00721157ae682-8b7359e5617mr19145037b3.12.1796832819002; Wed, 09 Dec 2026
 08:13:39 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208162039.2591293-1-simon.mikuda@streamunlimited.com> <6b187cb6.8af4976c.341d6d.36be@mx.google.com>
In-Reply-To: <6b187cb6.8af4976c.341d6d.36be@mx.google.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Wed, 9 Dec 2026 11:13:27 -0500
X-Gm-Features: Aa3M54qvjrBxVpbHK1FGcH8YqONGFE3VdVuqNwcCrlrBI4V_amy1Usp_xUiyFWI
Message-ID: <CABBYNZL8ssjW8y4hLOjQZiyCn8H75QYd6tO=4FNMJ7CEE1OdWA@mail.gmail.com>
Subject: Re: [BlueZ,v4,1/4] doc/org.bluez.MediaTransport: Add Mute property
To: linux-bluetooth@vger.kernel.org
Cc: simon.mikuda@streamunlimited.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Simon,

On Tue, Dec 8, 2026 at 4:55=E2=80=AFPM <bluez.test.bot@gmail.com> wrote:
>
> This is automated email and please do not reply to this email!
>
> Dear submitter,
>
> Thank you for submitting the patches to the linux bluetooth mailing list.
> This is a CI test results with your patch series:
> PW Link:https://patchwork.kernel.org/series/1236015/
>
> ---Test result---
>
> Test Summary:
> CheckPatch                    PASS      1.68 seconds
> GitLint                       PASS      0.86 seconds
> BuildEll                      PASS      20.78 seconds
> BluezMake                     PASS      314.90 seconds
> MakeCheck                     PASS      15.01 seconds
> MakeDistcheck                 PASS      149.09 seconds
> CheckValgrind                 PASS      362.12 seconds
> CheckSmatch                   PASS      325.26 seconds
> bluezmakeextell               PASS      106.49 seconds
> TestFunctional                PASS      1278.11 seconds
> IncrementalBuild              PASS      352.27 seconds
> ScanBuild                     PASS      1234.89 seconds
>
>
>
> https://github.com/bluez/bluez/pull/3003
>
> ---
> Regards,
> Linux Bluetooth
>

Copilot flagged 2 problems with these changes:

https://github.com/bluez/bluez/pull/3003#pullrequestreview-6264268438

--=20
Luiz Augusto von Dentz
