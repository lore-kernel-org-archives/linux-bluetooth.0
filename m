Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.76.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798911642;
	b=kADS/OuEYtZ1wG/5LqwV6EHoR7C2Zv9/Y4+WiXIjk/5dZ9HFCqVs2oNJkLjv9os6E9Yy
	 ZOzbRzaL1ZBg1ajRRA4SA+OUgduxt/g9GXFseCf1zvXyuYoR7QlIVHaAxStnqINVV2APZ
	 bMDTeKQurv2w/MVkgixuxDcTZoBJAmQ/dOa9Z+C2L0Mrw0dv2xHOxcWUrqbyXYEQn2grn
	 r6u9lwbOb2eSWD7T844vLBaOXVwdgwZX9Ve4767OVZ8nOm4zHcdFYoVog1Xb5XiD5LTt6
	 HBDmVOFYjllESn9qMG6l7mASrj9J1THmHOPAjcqRzixBT17oXTiEeR3pZtl6tiNsuDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798911642;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=dSSYWMicw2SvLbmXi3+rFaumo8+MP4rAUyoXpxLptec=;
	b=MwvjY025kKubY1tmPhrAy8wVopx4M5v5yQlYkOx13D1bIocsyzbwmZ6HKcW7hn/LFFah
	 oRd4DVIpm6UnjyP+zSjLzAjOB46JuK3wMKUXk7OAJZWkD5r3Ertv5EI8/8WWG1ZGjGAvr
	 Cc60lhymPcN24uDFI0wiwlVAIWpaCuztSeSu3il6A3oxYh7y4OPFC7nXqQFKbiwkA4WlJ
	 lJEFLhYMFI1QSnGCk8gKjnGsmlLmmkaqAp6PfxC5yh/uxOkcRk49r7lyCH5CgMn3GRrxA
	 78CPpnaivUdPsNQ/Ft1phEUv1BqlRUgln6z4FO7PhoX+kcjbzgO/f/GQOwIjbFhA7ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seznam.cz;
	spf=pass smtp.mailfrom=seznam.cz;
	dkim=pass header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=keVjNzhj;
	arc=none smtp.remote-ip=77.75.76.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.76.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB81606A31F;
	Sat,  2 Jan 2027 17:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CB81606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seznam.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seznam.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=keVjNzhj
Received: from email.seznam.cz
	by smtpc-mxd-6d8fb8bb44-lmf29
	(smtpc-mxd-6d8fb8bb44-lmf29 [2a02:598:96:8a00::1200:713])
	id 5f9cf9448fca02d2534007c6;
	Sat, 02 Jan 2027 18:40:19 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=seznam.cz; s=szn1;
	t=1798911619; bh=dSSYWMicw2SvLbmXi3+rFaumo8+MP4rAUyoXpxLptec=;
	h=From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	b=keVjNzhjGuE04Ymq2yka+3O3fs7y7xJ6E7ZqEkN+7dKyNGyVuG48p/sQy7Dg9qBoQ
	 5K4wDiKdP6j1UeNRFV2X6IOOoTwkQ9HE+vetlAXfs8c6ZgBoLCQAqLkbQWRqXMV7nz
	 XSdEuajPLwpCw4+zMmoni5erHdf+/ZMktTQRf+B5c3LwaXDkioOCWUjmEs3WlJP+Fo
	 5/lDtfBYxlC7WcIGlAcgYJvSB/gyTmgLP/rNqWCxtOgAaVKn/Eb9OEzBM869nP968l
	 ZWaojJj0A2xAoyGpHcHUC7dl9GXzu19RpDpRXllob7fI9BchhGxP86nZA50ti3G6Xi
	 SwswVS82NjTSw==
Received: from [127.0.1.1] (nat-118b.starnet.cz [109.164.49.118])
	by smtpd-relay-5dfd47847-9nnxm (szn-email-smtpd/2.1.9) with ESMTPSA
	id d5b6d8ba-9959-47d1-a8e1-210f082fcde4;
	Sat, 02 Jan 2027 18:40:00 +0100
From: Miroslav =?utf-8?q?Mr=C3=A1z?= <mraz.miro@seznam.cz>
To: Shuai Zhang <shuai.zhang@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
 linux-kernel@vger.kernel.org, cheng.jiang@oss.qualcomm.com, xiuzhuo.shang@oss.qualcomm.com, wei.deng@oss.qualcomm.com, jinwang.li@oss.qualcomm.com
Subject: Re: [PATCH] Bluetooth: hci_qca: WCN3988: Drop baudrate change vendor event
Date: Sat, 02 Jan 2027 18:39:57 +0100
Message-ID: <179891159700.3891443.16457559357505012883@seznam.cz>
In-Reply-To: <20261104095026.3414666-1-shuai.zhang@oss.qualcomm.com>
References: <20261104095026.3414666-1-shuai.zhang@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

I hit this on a Samsung Galaxy A52 (SM7125, WCN3988) with current
mainline: the same two error lines, once in three set-ups. With this
patch, 17 set-ups in a row passed.

It no longer applies to master, because WCN3950 and others were added to
both lists. I added WCN3988 there by hand. Could you please send a
rebased version?

The tests were run with the help of Claude Opus 5.6.

Tested-by: Miroslav Mráz <mraz.miro@seznam.cz>
