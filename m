Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796483726;
	b=PBOQ8pQh1awrU7NSC7Nsj+YsCybhjfyN+wWCNrVXwYHWUHBOD//Jy9CuTT6AZLS16RNo
	 LvVErdSyq5XXL7R0ZNsrUyKEWCS3gkETPTGtbojQ7B7ohUuTOnpzS3DdYWxwqzKGxCwtc
	 WRJLbe+qeXazbdDdaTt1I1hrSLGah4VZYWzarTY/YjQRv9HNW/fIaqp28z56aJcrtPqIK
	 VGUk/oWQMqExdPvl8vIv9FO/qh4ATX0RAXoyT12PXr4/9NC1JZKUKUragzdmGJXDN2Vsi
	 F87d+coasRMSBZe56zOhceAoLjfrsvKfPjz6s5CdUWFLnlkuBGGnY2XvMjNfA1o/IJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796483726;
	h=DMARC-Filter:DKIM-Signature:Received:X-Originating-IP:Date:
	 X-CM-HeaderCharset:From:To:Cc:Subject:X-Priority:X-Mailer:In-Reply-To:
	 References:Content-Transfer-Encoding:Content-Type:MIME-Version:
	 Message-ID:X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=pSThMsBNnN3wOY95twUODF/TB7mAAOSSyBD4wlNbv4A=;
	b=TQS9PlC/RtCQLgmsi+OipsKvGl8XJEgZY5dpDymAgRkGZm6/3+8qHczokGxnhX6Vj7Be
	 SxPZ50qIkvY41K7hYvXJAEhyLQ6feCPqKLckQqTOUrSyqVGLwE5sTjaLZz+bdC9iGxMqL
	 k2wtqyzk4T+dR2fAUhD9GH4YQtlTh7r0wnieu41lo6FKBjOBAbfjaF+gWkWLvW6qDMFOB
	 b8bBVk+sFA5UHxyWQzvAXP/nvI1fYtEo0UsNq8JgqtpMZPl8MmS+xaERFgdfVukXC69Ck
	 9Y4A/IbNQILDWXK3XfwifGWijPKFxYWrcvQXqz3rnuxDF+3JI9a9RT2i2MgE7OI9lfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=fail reason="signature verification failed" header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=WQ6T4qVM;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DEF61606A322;
	Sat,  5 Dec 2026 15:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEF61606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=WQ6T4qVM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:Date:From:To:Cc:Subject:
	In-Reply-To:References:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Message-ID; bh=8zVfKN3U1RrPw1ODFQbF/LH8Tq7shPqC0hSm
	6hSAkjQ=; b=WQ6T4qVMWIMiTkMapyZ2hMSpI7+7rwGWNGYgUSdp16e2Nb91KgXD
	u4MenVeTUBi63s2IljaiCGc1s/Gc+tnpYefSTMQ68jywrCahnYbxdkpWrUDGdxUf
	q0G1LXwy8QqVw2nwYm0J9hYdgIKjMTOZHdNBL7vcm6o1Q1PPejDdr98=
Received: from xiaqinghuan$mail.ustc.edu.cn ( [114.214.178.189] ) by
 ajax-webmail-mailweb2024 (Coremail) ; Sat, 5 Dec 2026 23:15:21 +0800
 (GMT+08:00)
Date: Sat, 5 Dec 2026 23:15:21 +0800 (GMT+08:00)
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
Message-ID: <678ca3bd.84fb7.1a246c62a6e.Coremail.xiaqinghuan@mail.ustc.edu.cn>
X-Coremail-Locale: zh_TW
X-CM-TRANSID:3ZYKCgD3tJmJKhRrDtAUAA--.33381W
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREMB2sTTSIzpQ
	ABsb
X-Coremail-Antispam: 1Ur529EdanIXcx71UUUUU7IcSsGvfJ3iIAIbVAYjsxI4VWxJw
	CS07vEb4IE77IF4wCS07vE1I0E4x80FVAKz4kxMIAIbVAFxVCaYxvI4VCIwcAKzIAtYxBI
	daVFxhVjvjDU=

YXBvbG9neSBhZ2FpbiBmb3IgdGhlIHRyb3VibGUuSSd2ZSBwdXQgYSBoYXJkIGdhdGUgb24gb3Vy
IHNlbmQgcGF0aDogb25lIHNlbmQgcGVyIGxpc3QgYW5kIHBlciBzZXJpZXMKcGVyIFVUQyBkYXks
IGFuZCBhIHNhbWUtZGF5IHJlc3BpbiBvZiBhbiBhbHJlYWR5LXNlbnQgc2VyaWVzIGlzIGJsb2Nr
ZWQKYmVmb3JlIGl0IGxlYXZlcy5JJ2xsIG9ubHkgcmVzZW5kIHdoZW4gdGhlcmUncyBzb21ldGhp
bmcgc3Vic3RhbnRpdmUsCmFuZCBhZnRlciBhIHByb3BlciBpbnRlcnZhbC4KCjIwMjYtMTItMDUg
MjI6NTA6NTggIktyenlzenRvZiBLb3psb3dza2kiIDxrcnprQGtlcm5lbC5vcmc+IOWvq+mBk++8
mgo+IE9uIDA1LzEyLzIwMjYgMDY6MDAsIFFpYW5odWkgWHUgd3JvdGU6DQo+ID4gV0NONzg2MSBp
cyBhIFVBUlQtYXR0YWNoZWQgY29udHJvbGxlciB0aGF0IHVzZXMgdGhlIHNhbWUgc2V0dXAgYW5k
DQo+ID4gZmlybXdhcmUgZG93bmxvYWQgc2VxdWVuY2UgYXMgdGhlIFdDTjc4NTAuICBJdCBzaGlw
cyBpdHMgb3duIGZpcm13YXJlDQo+ID4gaW1hZ2VzIGFuZCBQTVUgcmFpbHMsIHNvIGJvYXJkcyBk
ZXNjcmliZSBpdCB3aXRoIGEgZGVkaWNhdGVkIGNvbXBhdGlibGU7DQo+ID4gd2l0aG91dCBhIG1h
dGNoIGVudHJ5IHRoZSBzZXJkZXYgZHJpdmVyIG5ldmVyIHByb2JlcyBhbmQgdGhlIGNvbnRyb2xs
ZXINCj4gPiBzdGF5cyB1bmNvbmZpZ3VyZWQuDQo+ID4gDQo+ID4gUmV1c2UgcWNhX3NvY19kYXRh
X3djbjc4NTAgZm9yIGl0LiAgVGhlIGZpcm13YXJlIGZpbGVzIGFyZSB0YWtlbiBmcm9tIHRoZQ0K
PiA+IGZpcm13YXJlLW5hbWUgcHJvcGVydHkgaW4gdGhlIGRldmljZSB0cmVlLCB3aGljaCBib2Fy
ZHMgYWxyZWFkeSBwcm92aWRlLA0KPiA+IHNvIG5vIG5ldyBzb2NfdHlwZSBpcyByZXF1aXJlZCBo
ZXJlLg0KPiANCj4gdjEgd2FzIHNlbnQgdGhyZWUgaG91cnMgYmVmb3JlLiBJIHRoaW5rIHlvdSBq
dXN0IGtlZXAgaWdub3Jpbmcgb3VyDQo+IGZlZWRiYWNrIC0geW91IHdlcmUgdG9sZCBtdWx0aXBs
ZSB0aW1lcyB5b3Ugc2VuZCB0b28gbWFueSB2ZXJzaW9ucyB0aGUNCj4gc2FtZSBkYXkuDQo+IA0K
PiBCZXN0IHJlZ2FyZHMsDQo+IEtyenlzenRvZg0K
