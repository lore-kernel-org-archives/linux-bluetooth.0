Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796675112;
	b=A8dOfa5rrXedFUpjZYYw93b/NGWIS0IjiKBchocXdCqXH0VJMqhZLp5mmdXYtWtgc8hd
	 LsLwigL5FQMQ6IOrDEY27xNXzTSQ5ltnrGNiUfp65yWdyqaZJRKFqlr30MmNqY0xJnC3j
	 TlJIVjYWx67uhyZG+VRC5MkfVH6Lpyqw+2OvmGSsi0Zc950CnTaCofjiLzjhjajPhtz+X
	 vJDp3a84ePOMMBY38lGE//Hs4A945UQ3lPNU2mYSXVik3oW17gNWKBEhsmiAEdWaXiYD2
	 sqzsUjHZ2DXWWM4cJojHta5cinri+wwv07mTQsfqriy4AGiqgTUN1UyiYqDRRFYOaMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fSCMcWe1U+C3Fgo8T0Z6NoYqX3KlKs/yU9FLtWxaygQ=;
	b=p/yn9Jfa5EaZSVa5cgv3BR3DPfJt+06bjNOvQl7JWBGxIkaVIbsb2kR1ycAonD5WzCFT
	 8Eu5z1FaVd9mrAbe+mxO9uBoOF6rqmFOmqkGDVugkPfLbOWL3Xk5b3I9dy2yhZKcSSIol
	 jEaDWmuxrPCfY4xlz6tbjmZdl2IbUIA6ipLXDIjNnrMUwclSd1s21QZ0jGMxYduNTb2Fq
	 tBLrY7yCWed/tnZAVALRF4mER2/BKMSRnivDJVzWWHtZouuQY2kXxCDlpsuaSW259soFv
	 88uFK9lRfuZKI5zka25DAXwgnY52m7tXIPWtEKdhizMGHG/q3d/bLtCoXb1E02VdNlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1nAWQ7w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D11606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 20:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D11606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1nAWQ7w
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b5981c4834so33921597b3.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 12:25:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796675111; cv=none;
        d=google.com; s=arc-20260327;
        b=WSrk5hsTEif1ge6KUGSGd6h9u88jhDM0DrAjtTJVSqTDO0BmM4fx4YOt8KexuaaLvX
         jLNPXC4FaHOUQ/L86AEEkygbh5i6kM1IlUtrh70WGA8Bknczm+NI7N9Mop2mZyJu0cok
         pYEsoaN/TSa/cVe6p9/KLpB8zNdW5WcSLDuFwGFIntorI8GO7GBFfyYoZtRppcQ9Y+P6
         Y/3zfDx1pyTaXtLqk1Zqhepez0TF0oD+ItKIftKjI7PoslvWoHquvc9/Ulqo7YkfNO4d
         wLUrGM7cMmGoGQg0ULQucqMlfi7C0G4P4wK0ID4fTlPNC1EbnCDCXjaRCcs1DngKabQ2
         fv7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fSCMcWe1U+C3Fgo8T0Z6NoYqX3KlKs/yU9FLtWxaygQ=;
        fh=6/IZKGG3pl8w9Mc0XvtMlMZgjNdCfxaZa6ycsm4CP/M=;
        b=huBK9TxcohzpM19LMsrCuM+OLlclBzrcZROfY8bg7VXB1Aoua+iDrlcjuS+HfT3Swy
         DK8yxvIYroZlA6yd7O9h0L+3Mr71iyxxIdGdgyn5uKiO/v9Aw/99/oeN6Bpt1u2qo19p
         VE2baNC3aPF7mhRQRmwg8bTF3NprN1TyqjA9MUgcLuombjU2MrU+/0HxBbDFOzg2oXHA
         cfUNlkwV0ntR/IxAFvAXO07RYmvQIp4ylK/zuHeBg3MmdZTElL3DjVKr/tPtADJCSWq+
         0+ov8uSrXAVe0A5IPVqyFAQ7MACZDketp3sGbARYmM5oz3QqJdMZajGOfXeTChoHssyJ
         mCJA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796675111; x=1797279911; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fSCMcWe1U+C3Fgo8T0Z6NoYqX3KlKs/yU9FLtWxaygQ=;
        b=k1nAWQ7wVWIDZILUzYNdTOqQYoyoPGEfjWZiXMcRY95JF4MmMNc3CHSS9ZUlaMsbXX
         0QrLlsLEYDrDl9qmbMLnK051/1OFdx4gt/AiteA0xFLPKJLzVekA1L8FbLuKonDIEX0H
         Nko/Z9P+8Y/n0OhhXv6FPyk2fJPXnc1fpoL+x/jtihsg2ns/66qJC3DPUd4ndhK21rCK
         r/1uTy1NShhT4JzGBo0yRxee0zcGa01ISdipFrDbJA+nOAzA68+x9UnLrxiVSnrdO6I9
         JSrzon4t9zbGIbdEnpr6gGaHkSrsr0ZQ/A3LzAODvo2z0abBUiVX7Z5Uxh4jhK1/YFpm
         mgSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675111; x=1797279911;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fSCMcWe1U+C3Fgo8T0Z6NoYqX3KlKs/yU9FLtWxaygQ=;
        b=DsrDWfBf6v6nC+5Q2pyZMBrSiG/gddSZwEW6IOxrZMmTqE+m/9qc3+c/DoaA62wRMR
         qefBW74FTYEeMRORSBaWRTkeJr+8trml/0lb1XOyppNrd2lBBVNWxX7fv8R/yxRSnztm
         um3+S/1L91aH+IWgyIe9Xnra7CgCrRyAH4zeAzwMxBS/Ox+QpCNz9MtwMj52hGmX6VZU
         GPGRD11bxs6cgcjDH0X0m6/SKplB8potO52lmbcS+ZJH3CKjCJYC3++4voFoPtcTymJa
         s7YIoKqkxNhsIpdCRlV2DaQlpqrFxxn+y3OwSWdmc0wIf2MN8VNlxlK8VI/EsXDWDLmG
         jFBA==
X-Forwarded-Encrypted: i=1; AL+hErHwikBYw32lxPCSXurzqcVy8h3RjyuLNkSDUsIjRBUrdTrUxMiLbRj1D3zEJBssuTgsAMGxTeLq12xl1Dw8if4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFde/5WV2NJHKFTf4pHVwGOR02q4QfmPQtu2uzPyJ6pfKHyyGZV
	FjQqo1lW+HTHdx0WT2xRIp1D4EukM+BYFLHGMHkWbsZMgxPU88l2hRsVg+qCMect7RnrcFCXwY7
	EblBFJC5eqZVYiDxu8A0Z1q4co1YbhQM=
X-Gm-Gg: AZFdTZf7PGeqVxz57bwO+esb4/IV0ZzWGceEa2cNConkrRRDLoEq/ZGt+HExhN0/ouB
	ys2mWJxpUiJIL09vDA+ts0PAxsvzS76xJLvsydCAjauFDzKjxKYI6RVkl4DDLYEdGUierKf71C+
	lg8U0G2oyVqsDbKmXaKPDYYkIZJvy6MXmf23dv9v7yWSN4S/A6lRa4TApA4wU91m1ouwwtWBdrT
	H2mhANQOK27p9+EYARoXR8m2yvgt7z8U5mChX+Wx86MgL2kxyAygWg6ANxD07zh0O/nrAVvJBJS
	uwNbiP/nBfFMOaFYF7WYNHOFV4US9Ji16gsXfiHn/4gZD4eMYvBCseXsWNPb48CHT4dT2bTSkT0
	Whr+mmSbEsNwn1FS+a1VMoray1NmzYUKsB56iGCiCyTfT7rCoThC7eX1EP0lP/zOFCV34rewwtc
	fbF7sff3vbxGeLvMFLd85gvEYz7HL9iXJ39+n0fBwruHr/ZZEIIvG/zLFE
X-Received: by 2002:a05:690c:6d08:b0:8b5:94b7:2c47 with SMTP id
 00721157ae682-8b660d7cb28mr52201077b3.41.1796675110907; Mon, 07 Dec 2026
 12:25:10 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207154915.2417-1-lee@kernel.org> <CABBYNZ+oU7_pDC5d+U67jmZTk3KHp0Rmc=+Mo6dxX62hAZsn5Q@mail.gmail.com>
In-Reply-To: <CABBYNZ+oU7_pDC5d+U67jmZTk3KHp0Rmc=+Mo6dxX62hAZsn5Q@mail.gmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Mon, 7 Dec 2026 15:24:58 -0500
X-Gm-Features: Aa3M54oCXGw_XMsNmqs7nwTL9tCuGfLm37rppdwHAfFi7kauzfsly6-_667iYYM
Message-ID: <CABBYNZLwvtPf=7wWiUq0Uf6NoRHejduumMcQ+bjrtQAOSu-mwg@mail.gmail.com>
Subject: Re: [PATCH 00/10] Bluetooth: Fix 10 critical and high bugs across
 6lowpan and HCI drivers
To: Lee Jones <lee@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	"Pawel Zalewski (The Capable Hub)" <pzalewski@thegoodpenguin.co.uk>, 
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>, Alexander Aring <alex.aring@gmail.com>, 
	Bartosz Golaszewski <brgl@kernel.org>, 
	Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>, Chris Lu <chris.lu@mediatek.com>, 
	Glenn Ruben Bakke <glennrubenbakke@nordicsemi.no>, 
	Hans de Goede <johannes.goede@oss.qualcomm.com>, Ho-Jeong An <tedd.an@intel.com>, 
	Johan Hedberg <johan.hedberg@intel.com>, Jukka Rissanen <jukka.rissanen@linux.intel.com>, 
	Kiran K <kiran.k@intel.com>, linux-arm-msm@vger.kernel.org, 
	linux-bluetooth@vger.kernel.org, Marcel Holtmann <marcel@holtmann.org>, 
	Ohad Ben-Cohen <ohad@bencohen.org>, Sean Wang <sean.wang@mediatek.com>, 
	Venkata Lakshmi Narayana Gubba <gubbaven@codeaurora.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lee,

On Mon, Dec 7, 2026 at 3:24=E2=80=AFPM Luiz Augusto von Dentz
<luiz.dentz@gmail.com> wrote:
>
> Hi Lee.
>
> On Mon, Dec 7, 2026 at 10:49=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
> >
> > These issues were reported by Sashiko.
> >
> > This series addresses ten critical and high issues across Bluetooth
> > 6LoWPAN, btintel_pcie, btmtkuart, hci_bcm, and hci_qca, grouped by
> > driver.  The fixes cover skb header linearity checks, 6LoWPAN module
> > reference and device teardown serialisation, Intel PCIe ring index and
> > NULL hdev validation, MediaTek skb use-after-free, Broadcom device
> > lookup safety, and Qualcomm memdump work cancellation.
> >
> > Cc: "Pawel Zalewski (The Capable Hub)" <pzalewski@thegoodpenguin.co.uk>
> > Cc: Abhishek Pandit-Subedi <abhishekpandit@chromium.org>
> > Cc: Alexander Aring <alex.aring@gmail.com>
> > Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com=
>
> > Cc: Bartosz Golaszewski <brgl@kernel.org>
> > Cc: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
> > Cc: Chris Lu <chris.lu@mediatek.com>
> > Cc: Glenn Ruben Bakke <glennrubenbakke@nordicsemi.no>
> > Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>
> > Cc: Ho-Jeong An <tedd.an@intel.com>
> > Cc: Johan Hedberg <johan.hedberg@intel.com>
> > Cc: Jukka Rissanen <jukka.rissanen@linux.intel.com>
> > Cc: Kiran K <kiran.k@intel.com>
> > Cc: linux-arm-kernel@lists.infradead.org
> > Cc: linux-arm-msm@vger.kernel.org
> > Cc: linux-bluetooth@vger.kernel.org
> > Cc: linux-mediatek@lists.infradead.org
> > Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
> > Cc: Marcel Holtmann <marcel@holtmann.org>
> > Cc: Matthias Brugger <matthias.bgg@gmail.com>
> > Cc: Ohad Ben-Cohen <ohad@bencohen.org>
> > Cc: Sean Wang <sean.wang@mediatek.com>
> > Cc: Venkata Lakshmi Narayana Gubba <gubbaven@codeaurora.org>
> >
> > Lee Jones (10):
> >   Bluetooth: 6lowpan: Ensure dispatch byte is linear in recv_pkt()
> >   Bluetooth: 6lowpan: Validate IPv6 header length in setup_header()
> >   Bluetooth: 6lowpan: Acquire module reference before setup_netdev()
> >   Bluetooth: 6lowpan: Serialise device teardown with peer insertion
> >   Bluetooth: 6lowpan: Unlink devices without allocation in
> >     disconnect_devices()
> >   Bluetooth: btintel_pcie: Validate cr_tia in TX and RX MSI-X handlers
> >   Bluetooth: btintel_pcie: Guard against NULL hdev in GP0 handler
> >   Bluetooth: btmtkuart: Cache event code before hci_recv_frame()
> >   Bluetooth: hci_bcm: Avoid dereferencing freed device in
> >     bcm_device_exists()
> >   Bluetooth: hci_qca: Cancel memdump work items in qca_close()
> >
> >  drivers/bluetooth/btintel_pcie.c |  39 ++++++---
> >  drivers/bluetooth/btmtkuart.c    |   3 +-
> >  drivers/bluetooth/hci_bcm.c      |  22 +++--
> >  drivers/bluetooth/hci_qca.c      |   2 +
> >  net/bluetooth/6lowpan.c          | 140 +++++++++++++++++--------------
> >  5 files changed, 120 insertions(+), 86 deletions(-)
> >
> > --
> > 2.56.1.915.g69d5ec7298-goog
>
> Sashiko flagged 2 problem with this set:

https://sashiko.dev/#/patchset/20261207154915.2417-1-lee%40kernel.org


--=20
Luiz Augusto von Dentz
