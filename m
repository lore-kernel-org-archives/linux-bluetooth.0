Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678015;
	b=EL/a7J4ctasvG5HkgPOgGsUJbvrPjb2KJdhz46WpXRQT9fRozSFHu8m/9+WYrSLvfVBJ
	 NkoRQel2EGLdyW/Y9J6HQcOIOc2/1x9BDIMI3TdMBt09Hnsfg9kIae+GvP6AnjpEfuKnM
	 qusa6u1s+vvnskfZON3Vq1koor5ztiHJzRFQFl4pz16fgjdyPJATQSvBnXRIUHHDGpn4f
	 uh7XeqtYv/aV8MjpghPj8HflJLnzGwJUCDB+IfYtMx04YtNEdLCjqjkeNqw1ESnZOfnbq
	 L/uI3S+JEpfNg7h05lCHR+qMo4uD8NFyCL3jZQOjwqQZn2EKVAV/QkrqxLkYI0rPJMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678015;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=8BV1aHWfUIqJQMcYcbF94O1fr+OVzkH54JWE+1RC6oQ=;
	b=SQunKo0Vk7f4Ma5YdFjCILqc/mE3MmzPeIOyBAzibuuiLNloE2LAUUqSkzSt3XiUkqKX
	 9fIZM6UKPao+BGDZrNYBHgRtxiZh0HCGUfmPqCQonDXnVtj6WjVbfe9qXwlE26yoWBBGS
	 KGX7mJ7wsPTY74udz03XCVLE1gmDnAvuKdpI3Ct4pZbgfB5edewM0AU69UIFaV3ZFpriJ
	 zpZQ50PJTUr/kCRQkZyx+zL2KDKJycGVnTjo8lvsbPdj0pMAQBv1CyD7FUVzBsRCirSvm
	 wvHv5OGcyinHr+Dj6jZwwRvjr7rj7GuO3LxGdTHAP4JiT2udZQIyjTB2hAjm+nc400w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=UgBVO7uZ;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28013606A31F;
	Thu, 31 Dec 2026 00:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28013606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=UgBVO7uZ
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BV0kmvvF395219, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798678008; bh=8BV1aHWfUIqJQMcYcbF94O1fr+OVzkH54JWE+1RC6oQ=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=UgBVO7uZsuOBteC1yEWIdiyecx32T2P7O2XkcjBWqWVyljYWO4wECKuPIp/9jrtLI
	 IJikNsE+QU7e+W8u8NpBHZl4kSRGXDF4qrBAjOB0ibBGXFMT9H8q2/pxK0L5oynhje
	 7G3iVDDLS96xMJPNuEd/YG1RDrZF371y7lHvYff5wNLjfcOAEIFwmvVMgRhhGP+YEr
	 +/yfchJMeRflr3Qfpuai0Rx/z98Bzy5Cgi51BzlvpTOs4864rdanLKJoVSzRcsZcmY
	 boWPAcvYmIePL5OmSKVGU7r+r2OpixYeL5TClP8oj/dkBN5eXqQVwbtPIbozT1U4xf
	 JyKXdzakQq0/A==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BV0kmvvF395219
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 31 Dec 2026 08:46:48 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 08:46:49 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 08:46:48 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Thu, 31 Dec 2026 08:46:48 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Mayank Raut <msingh2127@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"linux-bluetooth@vger.kernel.org" <linux-bluetooth@vger.kernel.org>, Max Chou
	<max.chou@realtek.com>, Hilda Wu <hildawu@realtek.com>
Subject: RE: RTL8822ES Wi-Fi and Bluetooth firmware in linux-firmware?
Thread-Topic: RTL8822ES Wi-Fi and Bluetooth firmware in linux-firmware?
Thread-Index: AQHdmFfwAILBdF7QD0q3u3woe4Yd7rd2TnFw
Date: Thu, 31 Dec 2026 00:46:48 +0000
Message-ID: <3ad1161252e14e5497431b9832b633b4@realtek.com>
References: <CAEsGsF=qbJ_28zJnP4Jzex4akEqO-XvsrX785ABUynKyEoLSVQ@mail.gmail.com>
In-Reply-To: <CAEsGsF=qbJ_28zJnP4Jzex4akEqO-XvsrX785ABUynKyEoLSVQ@mail.gmail.com>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

TWF5YW5rIFJhdXQgPG1zaW5naDIxMjdAZ21haWwuY29tPiB3cm90ZToNCj4gSGkgUGluZy1LZSwN
Cj4gDQo+IEkgbWFpbnRhaW4gYSBMaW51eCBkaXN0cmlidXRpb24gZm9yIGEgc2V0LXRvcCBib3gg
KEppbyBKTVNDMjAwQSwNCj4gQW1sb2dpYyBTOTA1WDQpLiBNb3N0IHVuaXRzIGhhdmUgYW4gUlRM
ODgyMkVTIChTRElPIFdpLUZpLCBVQVJUDQo+IEJsdWV0b290aCkuIFVuaXRzIHdpdGggYW4gUlRM
ODgyMkNTIHdvcmsgd2l0aCB0aGUgZmlsZXMgYWxyZWFkeSBpbg0KPiBsaW51eC1maXJtd2FyZS4N
Cj4gDQo+IEZvciB0aGUgUlRMODgyMkVTLCBsaW51eC1maXJtd2FyZSBoYXMgbm8gZmlsZXMgeWV0
LCBzbyBmb3Igbm93IGVhY2gNCj4gYm94IHJldXNlcyBpdHMgb3duIGNvcGllcyBmcm9tIGl0cyBB
bmRyb2lkIHZlbmRvciBwYXJ0aXRpb246DQo+IA0KPiAtIFdpLUZpOiBydHc4OC9ydHc4ODIyZV9m
dy5iaW4gKGFuZCBydHc4ODIyZV93b3dfZncuYmluIGZvciBXb1dMQU4pLA0KPiAgIGV4dHJhY3Rl
ZCBmcm9tIHRoZSBmaXJtd2FyZSBhcnJheXMgaW4gdGhlIHZlbmRvcidzIDg4MjJlcyBkcml2ZXIN
Cj4gICBtb2R1bGUuDQoNCkFzIEkga25vdywgcnR3ODggZHJpdmVyIGNhbid0IHN1cHBvcnQgUlRM
ODgyMkVTLiBEbyBJIG1pc3Mgc29tZXRoaW5nPw0KDQpGb3IgdGhlIGZpcm13YXJlIHBhcnQsIHlv
dSBjYW4gc2VuZCB0byBsaW51eC1maXJtd2FyZSBhbmQgQ2MgbWUuIA0KSSBjYW4gYWNrIHRoZSBm
aXJtd2FyZSwgc28gdGhhdCBsaW51eC1maXJtd2FyZSBtYWludGFpbmVyIHdpbGwNCmFjY2VwdCBp
dC4NCg0KPiAtIEJsdWV0b290aDogcnRsX2J0L3J0bDg4MjJlc19mdy5iaW4gYW5kIHJ0bDg4MjJl
c19jb25maWcuYmluLA0KPiAgIGNvcGllZCBmcm9tIHRoZSB2ZW5kb3IgcGFydGl0aW9uIChmaXJt
d2FyZSB2ZXJzaW9uIDB4MzExZmU1ZTcpLg0KDQpJIGFkZGVkIE1heCBhbmQgSGlsZGEgd2hvIGFy
ZSB0aGUgQmx1ZXRvb3RoIG1haW50YWluZXJzLiANCg0KPiANCj4gTm90aGluZyBpcyByZWRpc3Ry
aWJ1dGVkLiBCdXQgdGhpcyBvbmx5IHdvcmtzIG9uIGJveGVzIHdoZXJlIEFuZHJvaWQNCj4gaXMg
c3RpbGwgaW50YWN0LCBhbmQgaXQgdGllcyB1cyB0byB3aGF0ZXZlciB2ZXJzaW9uIHRoZSB2ZW5k
b3INCj4gc2hpcHBlZC4NCj4gDQo+IERvZXMgUmVhbHRlayBwbGFuIHRvIHN1Ym1pdCB0aGUgUlRM
ODgyMkVTIFdpLUZpIGFuZCBCbHVldG9vdGgNCj4gZmlybXdhcmUgdG8gbGludXgtZmlybXdhcmU/
IElmIHNvLCBpcyB0aGVyZSBhbiBleHBlY3RlZCB0aW1lIGZyYW1lPw0KPiBJZiBzb21lb25lIGVs
c2UgYXQgUmVhbHRlayBoYW5kbGVzIHRoZSBCbHVldG9vdGggZmlybXdhcmUsIEkgd291bGQgYmUN
Cj4gZ3JhdGVmdWwgZm9yIGEgcG9pbnRlci4NCg0KTm8gcGxhbiBmb3IgV2lGaSBmaXJtd2FyZS4g
VGhlIGJldHRlciB3YXkgaXMgdG8gc2VuZCB0aGUgbGludXgtZmlyd21hcmUNCmZyb20geW91ciBz
aWRlLg0KDQpQaW5nLUtlDQoNCg==
