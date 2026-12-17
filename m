Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.16.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478325;
	b=al6CWWwtA+0n60T/bj36cwp3WXZBJuGEciXsVcy/4faqNwV+TvEzn1XEz5hEli4EqWVe
	 HAMAfaASImdJ09lngncjpgy7JiQHhnbaORevXzihDihtGZBx01otR0OHWU4QByACI1NS8
	 CWcxAyhKO8LQqrJ/2v9MqceW1X8Z4ezmkRmGS/L08zFMVL1XaBk5bxM6uPGTopG7LmovU
	 PRImOZPRJyiwiRvz08Mj9N6WmU/Ke/Mvmm+DrXLa8ZfbiiDUT9CuUuMqitlkCCcPPFBU+
	 KVpxfINzLbP+jbHlRJRqdcEsnn2eCsnK2k3XiuwWNQv0CWlMmsIH/4wvfNpvc8Hpgdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478325;
	h=DMARC-Filter:EX-QQ-RecipientCnt:X-QQ-GoodBg:X-QQ-SSF:X-QQ-FEAT:
	 X-QQ-BUSINESS-ORIGIN:X-QQ-Originating-IP:X-Originating-IP:X-QQ-STYLE:
	 X-QQ-mid:From:To:Cc:Subject:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:Date:X-Priority:Message-ID:X-QQ-MIME:
	 X-Mailer:X-QQ-Mailer:X-BIZMAIL-ID:X-Address-Ticket:X-QQ-SENDSIZE:
	 Received:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=SunC5turhUmWPWzR1VVQmYPkQWVlfXIuwsbFcWWyfuw=;
	b=IzdXA0lCS0djz8j5EqW2JptNhMwO9Wmtz+X8hm7aUazDYkXVlukyHK0U0f6c0K7KAYeT
	 M9TrZ6uU+ViNWlBhAQXBtli8v3tNOArGBKMr4pjRvBfqY5GYuxRbiqkpFTe7e61ZRHvtN
	 XETuVsQzHoGEBgPJ/9fOk4JPK1m/jw0/CBFhBdSUmDVrnsc4vSfWrmkHqh0T0Ad3kE6E7
	 33YSbllEOCT/KJCi3INACEqSlTzts9twRfREf2IstIdbWBMYLyZAG5nsWLtA1tXUqiV1p
	 lmdsB+kWmheTdijCoqa4CeSI2EwDC6qMLmWU+nEIZnZHjYWTazVuT+H1ANJHnhw3XxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=nanocode.cn;
	spf=none smtp.mailfrom=nanocode.cn;
	arc=none smtp.remote-ip=54.206.16.166
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 047FE606A31D;
	Thu, 17 Dec 2026 03:32:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 047FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=nanocode.cn
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=nanocode.cn
EX-QQ-RecipientCnt: 15
X-QQ-GoodBg: 2
X-QQ-SSF: 00400000000000F0
X-QQ-FEAT: D4aqtcRDiqRqrX+K4iacs8AGYdpcgC/gbHrqskj75Oc=
X-QQ-BUSINESS-ORIGIN: 2
X-QQ-Originating-IP: YfMNz27xWe2IxzakeFgzS4lo0oJgkzsNbqdLFvWZxIk=
X-QQ-STYLE: 
X-QQ-mid: lv2sz3b-1t1797478297t50ee95fe
From: "=?utf-8?B?5byg6ZO25aWO?=" <yinkui.zhang@nanocode.cn>
To: "=?utf-8?B?V2VpaG9uZyBHdWFu?=" <weihong.guan@gmail.com>, "=?utf-8?B?Q29ub3IgRG9vbGV5?=" <conor@kernel.org>
Cc: "=?utf-8?B?V2VpaG9uZyBHdWFu?=" <weihong.guan@gmail.com>, "=?utf-8?B?SGVpa28gU3R1ZWJuZXI=?=" <heiko@sntech.de>, "=?utf-8?B?Um9iIEhlcnJpbmc=?=" <robh@kernel.org>, "=?utf-8?B?S3J6eXN6dG9mIEtvemxvd3NraQ==?=" <krzk+dt@kernel.org>, "=?utf-8?B?Q29ub3IgRG9vbGV5?=" <conor+dt@kernel.org>, "=?utf-8?B?TWFyY2VsIEhvbHRtYW5u?=" <marcel@holtmann.org>, "=?utf-8?B?THVpeiBBdWd1c3RvIHZvbiBEZW50eg==?=" <luiz.dentz@gmail.com>, "=?utf-8?B?TGludXMgV2FsbGVpag==?=" <linusw@kernel.org>, "=?utf-8?B?SHVnbyBPc3ZhbGRvIEJhcnJlcmE=?=" <hugo@whynothugo.nl>, "=?utf-8?B?ZGV2aWNldHJlZQ==?=" <devicetree@vger.kernel.org>, "=?utf-8?B?bGludXgtYXJtLWtlcm5lbA==?=" <linux-arm-kernel@lists.infradead.org>, "=?utf-8?B?bGludXgtcm9ja2NoaXA=?=" <linux-rockchip@lists.infradead.org>, "=?utf-8?B?bGludXgtYmx1ZXRvb3Ro?=" <linux-bluetooth@vger.kernel.org>, "=?utf-8?B?bGludXgta2VybmVs?=" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 1/4] dt-bindings: vendor-prefixes: Add YourLand
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: base64
Date: Thu, 17 Dec 2026 11:31:37 +0800
X-Priority: 3
Message-ID: <tencent_041B3C8846352CCA35049C48@qq.com>
X-QQ-MIME: TCMime 1.0 by Tencent
X-Mailer: QQMail 2.x
X-QQ-Mailer: QQMail 2.x
X-BIZMAIL-ID: 16831604804385615142
X-Address-Ticket:version=;type=;ticket_id=;id_list=;display_name=;session_id=;
X-QQ-SENDSIZE: 520
Received: from qq.com (unknown [127.0.0.1])
	by smtp.qq.com (ESMTP) with SMTP
	id ; Thu, 17 Dec 2026 11:31:38 +0800 (CST)
Feedback-ID: lv:nanocode.cn:qybglogicsvrgz:qybglogicsvrgz7b-one-0
X-QQ-XMAILINFO: ND42uzdxTIzrE44YNAsOIs5gdQ0kKOJpt0+aZHR0bco8GgbAFjrKGs5/
	WEeeeT/ETiFTFX8VMdQYRHWTZSQUWrMi6MBP75cqzfMXK0mfMY0ivEHnk+8mCSNDarLzzc5
	ayKhfcavbwKmZ0Qg3ptBNwWQ7wyPtNCLM95g41Yut33L8b39HG+SmF2y8D/OqM4OVz7K0m2
	d6HknqTEPoNeEhBS3vva53CZEZgjKO6OrRMBzlJPE+vVDeTY7AJwDho9ojssjTNIvyg6dhc
	+KoLp1ZhVxpfbR9ltIBvWzfSb7WJk7n2tmsS3IPMBVHIkbbxx4DeBLwpY3hG9HjKX7Ordu4
	y7QuGQkkmZjp2kZloZYLyOYTz4L62BMN18jszcFxG4Qqd0rPlvTSv1QnIGdXuFsQ/SeWNgY
	JSCrC4n/Mj0zq+eD9wzePbipfCPutIVM8mhfChPcebZmxxKU5rZDpiqyTq7mtSSLN8od1qd
	qZid/RD5b1UBef6PuGF5yVaOcIaI6Tq2wnehYITRIhd+JTwB6sSkueY8ogWiCbyh02o2G/C
	XNs3fUT+DQ22XdQxQJNa2jdpdoJdfSXDIyAtG8gCs7EalwFCxksiVvqagorvxEET6+XpOMX
	Krfotzck7ECZArfUTsp5pdlfVyCYWUOLPpNwKAmWKZlVElDiHU6rfh24QQUAMtZU7v/m/OR
	Jv4xf7ZQeJ3Zvea+/wzPHorwWP4wzrCqleuo6las05eyDOtaUYls/rJymMpUPr7fjm1/dkL
	DvRG974wRbsaIQVklZa3yh4bwnV4ZGO1meZ/BEGajj88ev1KIfbHBcyGPMhjqlTEQA/UcWC
	n3gO+SIp7ONtIzw0G5zSInEK9+bhLBlmZ/jrDj3BIghnQHA0bMte014zs8+QkJziIEZRCr5
	2l87wBgzKDGORAhuyU0Dv0zFF2XpHEd15F77tvOAFMIn8qke0qTLtGE8cUcIRaeCfyh87sJ
	ZzbsIlcfhhfNmKtPGKL/aou4S
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0

PHJlc2VuZCB0aGUgZW1haWwgdXNpbmcgcHVyZSB0ZXh0IGZvcm1hdCwgc29ycnkgZm9yIHRo
ZSBkdXBsaWNhdGlvbiBpZiB5b3UgcmVjZWl2ZSB0d2ljZT4NCg0KVGhlIGZvcm1hbCBjb21w
YW55IG5hbWUgaXM6IEdlZHUgSW5mb3JtYXRpb24gVGVjaG5vbG9neSAoU2hhbmdoYWkpIEx0
ZC4NClRoYW5rcyB0byBhbGwuIA0KUmF5bW9uZA==

