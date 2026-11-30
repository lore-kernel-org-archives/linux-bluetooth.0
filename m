Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796059616;
	b=xhE+qJ2O7TpO2GYlDUk3yAPNbjlbfR1EnCnlJGax2X4ALlzErCFFNFchKDXi+wJq1Ylg
	 taLtPFZT+NFL6AIX6nIAMfyjDJd/ngNmjSB2cC/0djcv/eWdWbhQAJSH/4rO6Dy0jwNnb
	 Ux1m6mBQknBpeVvYE+GFVDx9CD5yCIDpClYw0dTK6IN0n1P77Mkh38oRQepMVic1w/XQ1
	 h6j8LQYcSE17U5lWv6od8PXsTJWSi7r0YxkCXX3+P++2vV53KWtWvZnAO3zZyx6tBeYdS
	 uBdZWwH44SNApU1xdEoT51I6S6qBjpDCcfQ/pPZ4ZojR1lSY5OhEc0O6rmYrU/s+qzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KILH40ghbnR+kRPTccbRjTJ1Td6FdmL8oPqO0TDcE+k=;
	b=yk1c5osfgJnc7CK2DoJhleHn7FfYHwWPf3VQIQVv9f7M5tGh/htrzD5HWqHW3iPCgfgP
	 JAJ2xN6Pvp/sJFSVL8gGIswc6071zqqJokUO9tf5kPp1xEwx+Ug1agvLmjqvkFt4JqQHi
	 WNrErdjdfzu97B7Q9Qefcs8kGIMQrV2yecxn6/N/qQdK2WCjStS2J//BimxFG9l7Cralt
	 AXCX627bvNleEcU4SwTtfjQQdJ7PcovWp2O9pWPmG5P2bRvjhyKTPjAhgv5iWCVO1Dl1J
	 7rUkJjFw6u4vzAbeZ2Aif+zlJ188q2ZM+nHNFBMnbro50a3bKFwQYUahBfb8CimNfjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lyWlZ9hk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF5C606A332
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 17:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDF5C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lyWlZ9hk
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67dc7eb1442so11583365d50.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 09:26:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796059615; cv=none;
        d=google.com; s=arc-20260327;
        b=AlEl+jxgACaFQ8HSqXxnj7f6d6MsFOJ80Idsnf6PFyRPRl+kiPlT87kCkFKOTSeb4d
         +OFchsVVRfuhAIvzLULjJWy9iwc8ooqO9+5RS7ZZ4EgR0t4thMYl8KSWe2GjOrlQKie8
         ZvHWGV8OlUIZrRZ33Dtzw7WARp1Mp2lIEYnkfsA2Q8bNxCXIwrG86GGOKmPjQE6BmMBD
         3ytV/JnUBBVfSZg5AWiKLznEmcsfnDFT+EiOjG/E5V2fv4fblfjC8MlPZYAoHgCMUIUT
         1UkJS18EYD05pnUnIa2mhzJQZG4W8fFeD1UL+tbk6FWaH1GTkC+hDBVcFOY30Dy18+OZ
         6MQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KILH40ghbnR+kRPTccbRjTJ1Td6FdmL8oPqO0TDcE+k=;
        fh=D1tzlqqCS4cipyiplet89Q2Oi9/CnN+yer6x14NVmso=;
        b=GjoojRUGHCNcjUhGG25sgPLhlMACY1k4MrqbmKS4VBVE7/OZfhRL/uZhu6q2CJFNwc
         /QOKYVZo3EF0KTzMHpBi0MWdwVwi3ZvQNE2AsugasZOfVEOAL0ncRkQIlaWTfjNh3ln8
         q3t/yAUHOPAmCiNsR3D6GtBybW6gbaBv3eIaIqEIK9XaP6bE+364A/EhHcuqbWKQ4sQH
         A7eugAdET76HUY2GFclk86JI2zW8D9PwYIly9hofk/ko6J2u35dsdW0inwKhM9GYbRLw
         vYWHKtCHamU4NH193C8IyVLHTh3lAJQqvepHnIcm1epxv+yS2R23oElC1lFfMB1wfpvc
         p3Vg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796059615; x=1796664415; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KILH40ghbnR+kRPTccbRjTJ1Td6FdmL8oPqO0TDcE+k=;
        b=lyWlZ9hkTj6hOmCBuDHwxTmrS25skUWujrxra64ILXKiu4D8LjIXISfXKUu7z3egky
         0SsqVYve1d9o0VVMPccORU6y/H5vjULUbBWcn1qO3aZhc1JNQg5ijrRcsiiSIE7oEpnt
         jnym2q+vYzn5o6Kw/VM4ldyaSVlDUoZO1YCKdAmoxAwcutRJy6ytU+sM2hAEJgOoG/35
         mMyl5/4PHXo0Qxj+tR1r2odC1GDbamBMl5Pn3jFf6UiiFAx+HsKzkNKUJ0vVMKwjTocw
         BuHAkgXSu8BuBpas0hgV7uFPSBVyAcPqu9gFkBPkCXN8e4rIZEZG0zEhRRD1XmPcYPSP
         k06Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059615; x=1796664415;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KILH40ghbnR+kRPTccbRjTJ1Td6FdmL8oPqO0TDcE+k=;
        b=BV1ynRwiYQk1+dGlWRZNd9fSuRgUMYKzc5BcIjGdhCtsuBk9JXTbRULbJsTET+enxc
         A5XUMqqwJTn6pPO4ubGiX7FGXfQh9MvmU8O1Q/QBlVdpYm1fdia4LeBlyQXi6/1uLVIx
         XpgbwQK9cGjHzHQFPb9eeCfuXedIySa/qJuv2Smxs68dJh2rAtxHx7yBUteapzuvX98j
         uG/3kRYZNnmNiR5k2Tk4xBOMRNJFb52h/jhSvlPi2t4c3KmR8evl7CaakAmlrBTcV2Zm
         sdEP2lKU29Cj4bX2CZcPV8BIXv5JNtZBjjE1FcYKc3SPP/ziIHy5gMnBppqOlmF79Fjv
         hg6g==
X-Forwarded-Encrypted: i=1; AL+hErGY/6vGijZa2I3FUJsEY5kKNtWB1McjLzwnLWdoJ7Mt0H5IHeqFCtIzXtQ/PQwMaJ5JY4TDtGsiAqYBWat2tFs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9AOmWugXutZl1nEwkvB4v3XhN033HM0ZNJdz9chpHfMC99rw4L
	/Bg1T96RfFYQYP0VxhmPPWZ05c4vmhJYVQ4YC3a52WZOUjbdHnK+DUPVKY/ox7C3/aEDeSntBMO
	kqC8+PTBZQjyo0EcvMaVnjH82E4ehtSY=
X-Gm-Gg: AZFdTZdHAadKoz1nBTz/xFpKL5SIZAtr4hizgCZlTP1Dvfyuue9B09sqr//6fyKadJW
	x4ri1O8s4yuqUXpLm8KajIc0bBhXnaE4tXih13dqeCfyIAjWAXxFuOX7ZwUzJjASAZyOrzyM6lp
	SNdYUKbL2pOZF5qUBpvT5DcVkHpX8rzETw20kl+2A2zyH1fFN8fNvKFhRx0Qd8yw/X/KuK2wPfx
	iXSG73r2mIIJJmWY+jWnwvVo0HwEDlQljKcmw45lN6FqFAKq3r4L1sRVO7ITgtBC2I5+dk8Etav
	1eQgFiCQe2bJvrRIPKd52vEeqcvinVOPcu/Yi2MYBkHJQTh/96DQtVmMx1NJM0zImJvMwpZcxrr
	mtNyRMUq0vHA3MbTWpQlZA7nxdmZbGT7mYTgw3/BdQ2hs2cnt9LsFgLZBT5ThYr7GLjCNalWvhD
	TqDuM63h5fTJ6BqXIBwcJ3RscOVcj1rI27XzB+uVu2TdVUXu6kPy7LRGsu
X-Received: by 2002:a05:690e:4806:b0:67c:6cfe:877 with SMTP id
 956f58d0204a3-67df43f35d2mr10115981d50.19.1796059614838; Mon, 30 Nov 2026
 09:26:54 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125084703.1578601-1-hildawu@realtek.com>
In-Reply-To: <20261125084703.1578601-1-hildawu@realtek.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Mon, 30 Nov 2026 12:26:43 -0500
X-Gm-Features: Aa3M54r1ZEP3Vqqj5KRu-19V7IbnGK4vy0JFlZaIBNoV87U0FMS5wnsYarFgYx4
Message-ID: <CABBYNZJ0Y06UrVz2qR9qmHqOvBYX75StdWi-HojM10aOj6=G3A@mail.gmail.com>
Subject: Re: [PATCH v11 0/2] Bluetooth: btrtl: Add firmware format v3 support
 and RTL8922D
To: Hilda Wu <hildawu@realtek.com>
Cc: marcel@holtmann.org, linux-bluetooth@vger.kernel.org, 
	linux-kernel@vger.kernel.org, alex_lu@realsil.com.cn, 
	jason_mao@realsil.com.cn, zoey_zhou@realsil.com.cn, max.chou@realtek.com, 
	kidman@realtek.com, arunr@valvesoftware.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Hilda,

On Wed, Nov 25, 2026 at 3:47=E2=80=AFAM Hilda Wu <hildawu@realtek.com> wrot=
e:
>
> This series adds support for the new Realtek firmware format v3 and for
> the first controller that uses it, the RTL8922D.
>
> Format v3 replaces the flat epatch container with a section/subsection
> layout that can carry several independently configurable images, selected
> by key id and IC cut, each with its own register fixups and optional
> per-image config file.  Patch 1 adds the parser and the downloader.  The
> new code lives in btrtl_enh.c, which is linked into the same module as
> btrtl_main.c, so the lifetime of the parsed image list follows the existi=
ng
> btrtl_device_info and no extra module or symbol_get() dependency is
> introduced.  Support for the existing v1 and v2 firmware is unchanged.
>
> Patch 2 adds the RTL8922D id table entry, the matching quirks and the
> MODULE_FIRMWARE() entries.  The firmware binary will be submitted to the
> linux-firmware project separately.
>
> Both patches are needed for a working RTL8922D. Patch 2 depends only on
> patch 1 and the series should be applied as a whole.
>
> btrtl.c is renamed to btrtl_main.c so that it and btrtl_enh.c can be
> built as one composite object while keeping the module name btrtl.ko.
> The CONFIG_BT_RTL option and the exported symbols are unchanged.
>
> v11 fixes a link error reported by the kernel test robot and addresses
> the Sashiko review of v10; see the changelog in patch 1.
>
> Testing was done on RTL8922D over USB (0bda:a82d, chip id 55) with
> rtl8922du_fw.bin; the boot log is included in patch 1.
>
> Alex Lu (1):
>   Bluetooth: btrtl: Add firmware format v3 support
>
> Hilda Wu (1):
>   Bluetooth: btrtl: Add the support for RTL8922D
>
>  drivers/bluetooth/Makefile                  |   2 +
>  drivers/bluetooth/btrtl.h                   |  87 ++-
>  drivers/bluetooth/btrtl_enh.c               | 794 ++++++++++++++++++++
>  drivers/bluetooth/{btrtl.c =3D> btrtl_main.c} | 238 ++++--
>  drivers/bluetooth/btusb_main.c              |  26 +-
>  5 files changed, 1066 insertions(+), 81 deletions(-)
>  create mode 100644 drivers/bluetooth/btrtl_enh.c
>  rename drivers/bluetooth/{btrtl.c =3D> btrtl_main.c} (88%)
>
> --
> 2.34.1

netdev sashiko found the following problem:

https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261125084703.1578601-=
1-hildawu%40realtek.com

--=20
Luiz Augusto von Dentz
