Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796482786;
	b=JfiH7H58Ovo+Q1c++bVSqKWsCpovdUZ9aVsbGAQhzmmo9NRMZvFijhUyXSNmhM82qvfQ
	 JHvKAa4DWFi0Rc9DkkgWmHSmc7tqyONjJuwYvRY1JPxCDnf2j8Y/DlwFJEtADbhYgNF6D
	 sIfhrMPy1TUE7S6kqq3ZJXhAATVdD8z2Z2qGiWeaBIa0K9GokwWkEZ5CW4qNl6fmK9ASo
	 E6XKIuQwGz72HxTi8vb0Mu1Jbwq/6FbNSurHw0guSIy2nRFtNl7YbOfGgFrfNxfhNww/E
	 xuzxLLD+q1cXDQW0KVOM5CJuKaUUZ8daw0UDVmCSxjo1KlrnaxAcxGMrZVj26jhQzNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796482786;
	h=DMARC-Filter:DKIM-Signature:Received:X-Originating-IP:Date:
	 X-CM-HeaderCharset:From:To:Cc:Subject:X-Priority:X-Mailer:In-Reply-To:
	 References:Content-Transfer-Encoding:Content-Type:MIME-Version:
	 Message-ID:X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=Re244IB4CRgnV/X40PhRV1lwsMzAGpmIgNUwYXEqT3Y=;
	b=tGBzdqzfpPUbyV6eyfdxzUcGfKFJ9/st6soBY2WldH1HJHWpTC/Y9KjPPgS2/7dsktDl
	 7MIG+NnshtZGJCR9Lnlquheeh6kJmyMSap+opSlglj21Q218PoQNnlMJpxwbopdPNPBhC
	 hfie8J1aWy7vACA/0m2k8tDT4OSCLoaeNP4Jp4G8/UHqatCq1DkgTRfJCWvmwHQyC7brb
	 WSfaNiz3U06CpWv2DJgKYsswSahJ/9awb8mkqdRH3t7daKc9JGWigVTGwfVw839vCa7Y8
	 n+koHSk5nsUVfpsuMdRcjVYumYLQBsi0dHMTTJIqxJDGubLRYCuxoqxaDiK3kYu48fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=fail reason="signature verification failed" header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=k05b4QbS;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9F02606A330;
	Sat,  5 Dec 2026 14:59:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9F02606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=k05b4QbS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:Date:From:To:Cc:Subject:
	In-Reply-To:References:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Message-ID; bh=s2BZOg+nkXf9CYogDJNYYuFnWAkVWaQDul1t
	X+ndjCs=; b=k05b4QbS4cVTEVUyHLLUH/BawLdAnt5b3F22hfmSJCy+RlZMc7kh
	M3H+wvenAQsEfr8Xqdcs+/T+zTaMAnKDv56Oh5RRWmHP1dFJM5Lw4j7L+Ms/boLd
	LDgemNVmAIyEv61UQx9m2vHTR6W9KP0aY/G58EPpxQjWRBEsuwc3D+I=
Received: from xiaqinghuan$mail.ustc.edu.cn ( [114.214.178.189] ) by
 ajax-webmail-mailweb2024 (Coremail) ; Sat, 5 Dec 2026 22:59:39 +0800
 (GMT+08:00)
Date: Sat, 5 Dec 2026 22:59:39 +0800 (GMT+08:00)
X-CM-HeaderCharset: UTF-8
From: xiaqinghuan@mail.ustc.edu.cn
To: "Krzysztof Kozlowski" <krzk@kernel.org>
Cc: "Marcel Holtmann" <marcel@holtmann.org>,
	"Luiz Augusto von Dentz" <luiz.dentz@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	"Bartosz Golaszewski" <brgl@kernel.org>,
	"Rob Herring" <robh@kernel.org>,
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>,
	"Conor Dooley" <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: Re: [PATCH v2 2/2] Bluetooth: hci_qca: add WCN7861
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2024.3-cmXT6 build
 20250609(354f7833) Copyright (c) 2002-2026 www.mailtech.cn ustccn
In-Reply-To: <aaf06f08-845e-4db1-b73d-cfa853d456c8@kernel.org>
References: <20261205050048.2994538-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261205050048.2994538-3-xiaqinghuan@mail.ustc.edu.cn>
 <aaf06f08-845e-4db1-b73d-cfa853d456c8@kernel.org>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=UTF-8
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <10d5f287.84f69.1a246b7c84a.Coremail.xiaqinghuan@mail.ustc.edu.cn>
X-Coremail-Locale: zh_TW
X-CM-TRANSID:3ZYKCgBHBZrbJhRrLs8UAA--.34159W
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARELB2sR+6J5sg
	BGsy
X-Coremail-Antispam: 1Ur529EdanIXcx71UUUUU7IcSsGvfJ3iIAIbVAYjsxI4VWxJw
	CS07vEb4IE77IF4wCS07vE1I0E4x80FVAKz4kxMIAIbVAFxVCaYxvI4VCIwcAKzIAtYxBI
	daVFxhVjvjDU=

c2luY2VyZWx5IHNvcnJ5IGFib3V0IHRoZSBvdmVybG9vay50aGFua3MgZm9yIHlvdXIgbm90ZS5p
J2xsIG1ha2UgaXQgbGVzcyBmcmVxdWVuY3kKCjIwMjYtMTItMDUgMjI6NTA6NTggIktyenlzenRv
ZiBLb3psb3dza2kiIDxrcnprQGtlcm5lbC5vcmc+IOWvq+mBk++8mgo+IE9uIDA1LzEyLzIwMjYg
MDY6MDAsIFFpYW5odWkgWHUgd3JvdGU6DQo+ID4gV0NONzg2MSBpcyBhIFVBUlQtYXR0YWNoZWQg
Y29udHJvbGxlciB0aGF0IHVzZXMgdGhlIHNhbWUgc2V0dXAgYW5kDQo+ID4gZmlybXdhcmUgZG93
bmxvYWQgc2VxdWVuY2UgYXMgdGhlIFdDTjc4NTAuICBJdCBzaGlwcyBpdHMgb3duIGZpcm13YXJl
DQo+ID4gaW1hZ2VzIGFuZCBQTVUgcmFpbHMsIHNvIGJvYXJkcyBkZXNjcmliZSBpdCB3aXRoIGEg
ZGVkaWNhdGVkIGNvbXBhdGlibGU7DQo+ID4gd2l0aG91dCBhIG1hdGNoIGVudHJ5IHRoZSBzZXJk
ZXYgZHJpdmVyIG5ldmVyIHByb2JlcyBhbmQgdGhlIGNvbnRyb2xsZXINCj4gPiBzdGF5cyB1bmNv
bmZpZ3VyZWQuDQo+ID4gDQo+ID4gUmV1c2UgcWNhX3NvY19kYXRhX3djbjc4NTAgZm9yIGl0LiAg
VGhlIGZpcm13YXJlIGZpbGVzIGFyZSB0YWtlbiBmcm9tIHRoZQ0KPiA+IGZpcm13YXJlLW5hbWUg
cHJvcGVydHkgaW4gdGhlIGRldmljZSB0cmVlLCB3aGljaCBib2FyZHMgYWxyZWFkeSBwcm92aWRl
LA0KPiA+IHNvIG5vIG5ldyBzb2NfdHlwZSBpcyByZXF1aXJlZCBoZXJlLg0KPiANCj4gdjEgd2Fz
IHNlbnQgdGhyZWUgaG91cnMgYmVmb3JlLiBJIHRoaW5rIHlvdSBqdXN0IGtlZXAgaWdub3Jpbmcg
b3VyDQo+IGZlZWRiYWNrIC0geW91IHdlcmUgdG9sZCBtdWx0aXBsZSB0aW1lcyB5b3Ugc2VuZCB0
b28gbWFueSB2ZXJzaW9ucyB0aGUNCj4gc2FtZSBkYXkuDQo+IA0KPiBCZXN0IHJlZ2FyZHMsDQo+
IEtyenlzenRvZg0K
