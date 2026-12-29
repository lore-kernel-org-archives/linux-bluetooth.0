Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798570971;
	b=mnMC+DWwzOO6c+q/fFDRXGNwnQ3BW7l1K1qqAdKFl6d7A2gimm90I8GbJiqLBcO5xlHT
	 EHwbb/SOFHg/cHVr46TnKcsO5cKUdjNsmWET7KT83NYVU8993AaGUEWtGBNWo2lxtB4i3
	 HGc49Pxou98txnl57yq8mxSGif5dF4QXAU7GJ66HzZZiSC0zi638f+jIlvDPcY3Vu0J3W
	 4tQLSNs9+ZurMge+f/D+Zg4W3c7o/eXuiKz1UecalWyXmZWFBE50LEE0QGV9KUqFnVNUS
	 NYP3lvYuVEVp4dEjKqZoCXTB+lYZ9JG1AVKH3OkwmDYQp+MtTuiopq99Fw6vJSW6KIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=RaElsP2yxcDlvbdAM/KmJwKg01VN8OJ7facP6bWGBcA=;
	b=PaxKkY7z5cXD8+oO95tDQ5xAB9Ex6aeRzTr4tlFcg/b946lDeGvxApRUPCOw8LfEot8V
	 xaUwZA/lIpD3+jOQXV8oqeoHHiuuZmsJr1L4TVWfntIhTkjrbRJUBFpDb+/422Evg4qRS
	 jIJTKIIKVRlbyxzYVM6UAugQjUgs2f/nnHXA0fJ+gEdGD/56IHJsKD1Ksf79jq0/55qMe
	 JuUfehdUdzTXCX7nsUBMG7vbZRKTUL/bhlsaOVjGMWUIANvnK2j44c3kOlHGiWKU+f01G
	 ejz7l6n5rMm9OprUVqDu3I3QCYlVa1WkIDcTsEQyyztuzsmzGzKFM/yDiCmsR1JJl5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oOnSzpPN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7823606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 19:02:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7823606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oOnSzpPN
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-6820c83584cso5514052d50.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 11:02:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798570970; cv=none;
        d=google.com; s=arc-20260327;
        b=raD/VoCjAzJe2Rqv3bqTWl0MFhe1Hd9LEpb6FdjM/NKNWX0hEoOWLmyHfyLmt/Qjm2
         XXdb4i5vrNTX/AlbmomHgKXWQcimMxO3J2wyzuWY/bQSvA7NGiZb0s2eu+D4j4v7i1Mh
         2W41fiS7rwcK94mI6LgvfNHdKRm60HQ09CZoIVLn08/97Tf9HhssXV4shO4RoXe7/+aF
         9u3sGkPDmOcyL9DzHKCyITjoYFgmJqZNRPR+BNEwITTy5df2b/4SNwP6UwbC6uDqRIAk
         7fhbNLSOZuCbiQhwrIsfFx+KEJBAmbPheiEKvi4rTXnx+ZqSEycpLDWDgGW8WqoiRf3L
         +c9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RaElsP2yxcDlvbdAM/KmJwKg01VN8OJ7facP6bWGBcA=;
        fh=H/1GenyvBahemG9RYTbej/aqYWrowHaccOq3KAhOphI=;
        b=qSBDV3oYbbdubWYJ5qp13ZUAqZcMj52YWL1i/n35fgRM/l0gS1PYSObpgwPL9941eb
         eVMyVm3MAVVCd622u5vs0RStnpYmQSbnnb4LCygKAurGpWNX5VvfakLU9uV85hlOquxX
         oHaDyYfz91IznQN8nXW4GGRIZ9wRWsqJQ5k9uSBvjgQOD+PGd7TrPgKIFw2FL7NyQaRy
         xY2KFOypcNpF2izIiS2m9rIpS5OpQYibqVvsGTDfcebo/AFnAlMIqr9OVMpNaokVIj90
         1uBDjn+SWkXKt6UU/I2dI8aKCb5bvYhJOq8/uvUrso3n2x4zGj8ClHmGZV16735CHCJo
         HXfw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798570970; x=1799175770; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RaElsP2yxcDlvbdAM/KmJwKg01VN8OJ7facP6bWGBcA=;
        b=oOnSzpPNrEUUa/QumPsjb24HY5UbP8mxFmiG+Gy6/lavwMt8voTXVANT/qZWogvCmC
         F/rPRxJ3rYdEswnLhhP1utzv6IYr0VGTs6u4qFLclwviyL1L+IKnHVTSNtOEScYGdyUb
         eUduGJJtiQI9HJjVvxxkPoLpQjT5ix7yCFk4nIUSIJWpj4JdDl7mCaXMhqU9srlRbXol
         tSlUHPfpnoBqFJJZzM5g6yF0ZsvCCLnBoxG+mIzXAM7b7DeTKYINMXLTBXstQ+dfbMuL
         sJJ2X1rYzYaP0yNmBM9sEwn5AXaaOOqII3FgEWwPmnwRGdA+jLG06n2ZGj+tnH3RfE/Y
         vGmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570970; x=1799175770;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RaElsP2yxcDlvbdAM/KmJwKg01VN8OJ7facP6bWGBcA=;
        b=FcZrDPFYYyxMNhAjb9rymryZhNsocdFdDOFZZQtz8A82JIgYcT2QF78JO1CKWfhNq2
         gjawug5w6+g3/v3fKQdXL4KLX+61wRKKk6bQqbp7GU0Q+Ykk1FzvW59YpHoETn+nSkxX
         HrAEsCW5VvXZgkNkQ8tZ8LeTKnZ1L/8s0pCtvUxivTbD8pxgGAzlISmvGTNpx6dgJ4BP
         RQFjJs8QqCnJ5KsSzPm78MQ8DhbOzocb9QycYkc1Ma6o6juqpVJ+V8bTamGegsSnPCCI
         RzvJHlYwg+QNDJq2YYHJ7V+f9UjTR0FGNIYeGwtMw5N5gU89rYD7jt/ykA57OIdFRkcQ
         fuUQ==
X-Gm-Message-State: AB4q+uFP7BBMV4NiMmAxo5j5u4NPI53bxxS34/kolIDYKhbMH419XAUJ
	Q1E6Y8+6+P1JhzvZxynv48ur1en2pjmqMgB4QHKEFczxpgfGF4v50PFiQqsfCAmj7c7L8aAPP8X
	1c4AkG9cnguYqAfIG/UyhZbofsOP1w1eX5gaq
X-Gm-Gg: AZFdTZe9DkEZ9swhtR/n3uE0SAs7hFU8YmWjmvnA8c4tVJhNlbBxHZFUQjyHqqpfsdG
	nS66J34uitMgmNrXZ5lTP+Hj3AnqkieRvJKcx2eNBfiXeV3UgWnyCgC0pL5ucVwG8PEjoqoIkVI
	8fZOnstyuk/TwL5Uku6GLBcsLIPjxmXu9idOXECPbpAzaX4o2xEGIJ4FD/5hQyL2vY4qK6NWW+J
	/GqNC1SAfgHsmRZS5TUkQNBAYtJ7vrUX8oe0tM16DaAUgUa8Gqwq14eBi4SZWt9+qkVS0+mUmGH
	pwyZLVAh4RENxNFGPiJCOZk59eUz4a2E0jxM1mrUpftGxbdv4LEKKlT6UcHC78tYEUVq0mDrMQo
	Fdricf4gkIiBB6XuenHG1h+Xpmw3MQyCt2mu0VsKYi27gjSyv6pw3AV6gsZ8L7HJbMF3+a55/NC
	EdGHoZwqfJwpj48bIB/6OQsfeegzjF5L4xVWUiWSqVCArH4rhtvxmZ66OAViiYGsKDKI45hOeWv
	khAnQ==
X-Received: by 2002:a05:690e:1919:b0:682:1040:ea7d with SMTP id
 956f58d0204a3-6821040f708mr5320986d50.15.1798570969737; Tue, 29 Dec 2026
 11:02:49 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221120338.89899-1-jgallegohijo@gmail.com> <6b2955c7.126b5116.121fdc.29da@mx.google.com>
In-Reply-To: <6b2955c7.126b5116.121fdc.29da@mx.google.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 29 Dec 2026 14:02:38 -0500
X-Gm-Features: Aa3M54rQtb06mFmMOpo8Z0zeBkQlOpG3FJRBNq8v2tMBTzHfrgMLDSZ5Tg1vhAE
Message-ID: <CABBYNZKHhFWxjHkgX9=d9Wp1xogZfJHS6hyyO9xgHY8Aj18BNA@mail.gmail.com>
Subject: Re: [BlueZ,1/2] shared/hog: Use Write Long for long Report values
To: linux-bluetooth@vger.kernel.org
Cc: jgallegohijo@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Juan,

On Mon, Dec 21, 2026 at 11:37=E2=80=AFAM <bluez.test.bot@gmail.com> wrote:
>
> This is automated email and please do not reply to this email!
>
> Dear submitter,
>
> Thank you for submitting the patches to the linux bluetooth mailing list.
> This is a CI test results with your patch series:
> PW Link:https://patchwork.kernel.org/series/1250246/
>
> ---Test result---
>
> Test Summary:
> CheckPatch                    PASS      1.00 seconds
> GitLint                       PASS      0.65 seconds
> BuildEll                      PASS      16.77 seconds
> BluezMake                     PASS      239.57 seconds
> MakeCheck                     PASS      14.06 seconds
> MakeDistcheck                 PASS      121.21 seconds
> CheckValgrind                 PASS      300.78 seconds
> CheckSmatch                   PASS      267.94 seconds
> bluezmakeextell               PASS      86.24 seconds
> TestFunctional                PASS      1657.97 seconds
> IncrementalBuild              PASS      268.42 seconds
> ScanBuild                     PASS      988.46 seconds
>
>
>
> https://github.com/bluez/bluez/pull/3084

Copilot flagged a couple of problems:

https://github.com/bluez/bluez/pull/3084#pullrequestreview-6547413821

I think we would be better off incorporating the check for MTU at
bt_gatt_client_write_value and automatically switch to
bt_gatt_client_write_long_value in case of long writes are required.

> ---
> Regards,
> Linux Bluetooth
>


--=20
Luiz Augusto von Dentz
