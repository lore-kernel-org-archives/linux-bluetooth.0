Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451424;
	b=eAiKaBNaZtuK5S8EDABJ9IQyQX5PCsH4u6GFXdnH23VsrXwOlJmwzKX18ICERmjD8tEF
	 lAfpBcSY4vTH6Ji9JD39WtuBA4L3/TmZp16e8YKMNjzlLiUYPByu3KgU1oLFd5eNRwYuL
	 PIBw2LhiWxHJK9JqhiFTASAeh3wx3eXg0j0Zkn0OlxtW0XLIkP9z7FaQaHC0L4A7tjHHl
	 Fi1tzgpW7HxXJv8Qv1EyH0bk1A/Xzl9vgdHZvsfNN4HfZrJYO1JCsem4ocmjNFl/hl4aV
	 IyTGH+PJHmOKJ3TNZB2pHI3GJAlhOAvf/4r4yhElcwjdHPcPUAatRHxzmo63xDb5B3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451424;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=IsDAvc5Kq5yExaTb13N3Y6CfESWfPCMsiWZXmEr/s+M=;
	b=tbLxavgPxhY++jhrdORksSpNk0KWaq6o82zPavV/njiKnrGBmSpHguWIK2cpurrwHEgW
	 r5yw4dRgIIs7OzGVDI5/9ZjtDhGJhhGwL/44iDn5Qwzk1/m9D3i6lMRIVIQhR6DAhhhwV
	 qj2STHLOVXvjQNozxdnriZhW/n1gpb+vQKsMRRTwgx4tH2NohPXSnxWZhjbh2/J900bEl
	 Gx6fefoB1/mhEtnPJ4ik1ImRRoUwKgEzVweFKbKXGulqh+ALYnZu+069dIv5QO+KgUR9n
	 PeVj2YjsN51DiGJ3F9RPwISKoobtglQE2VZhfVss9Ud2PDXC3EEPkfLylCLLc5+nOdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=KFnxwRuU;
	arc=none smtp.remote-ip=212.227.17.12
Received: from mout.web.de (mout.web.de [212.227.17.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 075BA606A31F
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 09:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 075BA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=KFnxwRuU
DKIM2-Signature:  i=1; m=1; t=1798451420;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWJsdWV0b290aEB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:gaFgYMt4vHLHv2OjSCx4xVSl66pm
   nTovlf+btzNRXBDDZYi8/w+Zj9hIn9/Lp3fsEbgEPeHLBb+/THXQ7B4UkD2Pc1f1n4fvYyI4f6R
   gVzHbyNjEUAgMNiWecXEX6/zfBdaLtJ93bBKO/t8nuHIgb5Kr8dwk39FOHKG7E+g4pSY9zAteq+
   dVcWkf9J/qd7ksrgm1pbIZ8i44oJVmNfrjmoyLmNOs+JEHfkUbW5X7u6R4etNbBWJC0iS6pcnAK
   QGWHJ+lhf5IREsJu9/7fu8nBnx9eVrf27J6Ag+vHZM+7EwtZo3v1219uJsZ8HDcJVMt4C3lCuNl
   nP9cNV1Rqemi1w==;
Message-Instance:  m=1;
 h=sha256:
   qgK+mltqwECJUi7LJj3qUcq/76wp0i3qhMI8fNLLZFU=:
   IsDAvc5Kq5yExaTb13N3Y6CfESWfPCMsiWZXmEr/s+M=,
  sha512:
   u8tp4rLyf/D6vOhgialctYheiJXa/0O7Y+6GNnw5y0NGAKaaERZMyPR+UffGP4nD/q2Z74r9I31ROkk6oY30TA==:
   UylHFTx1QlMc3eg6mmAmCSfrKBKoehQXOPJXSG0OLObbnNsy/Ab0yy+TkXn2HOVnVqedcYLJcaQevnC7ja4ZvQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798451415; x=1799056215; i=markus.elfring@web.de;
	bh=IsDAvc5Kq5yExaTb13N3Y6CfESWfPCMsiWZXmEr/s+M=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=KFnxwRuUAbo5yWmaCXCbCNvTFYFXtPlYR6wmu5RKc86ACHWSF3mPveDdK52jz6Er
	 Z46H5NpKqJKdo4OuXLnYH1ysocZV7um5xp/GBjjFxO3iTS+bkLV3qhlAHM2VF52hv
	 uZQdKR1dP+ENB7tZ7wcICcAw34l0Np8JNC7UyWblcAXZE87taBliW9EyYL3t1fI79
	 hVFBVzU0gtpv8eyLXZlYek9/swS6iBuwrLYOETZgj04yf7+zhMZt7/+F/Ky7ky7oW
	 PZgCFpIJuEUBLe+tRpBdbE4VZZNahUJUU0QcZAMpn86OuMd9IBKJIkOLGfU4HQuIK
	 UT6IPgz6Valb0DK4Xw==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MRF3W-1xwTLv2f36-00MD07; Mon, 28
 Dec 2026 10:50:15 +0100
Message-ID: <e4df51be-16a0-4219-a6ed-6c4e2b436bc6@web.de>
Date: Mon, 28 Dec 2026 10:50:13 +0100
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [1/2] Bluetooth: btusb_qcom: Implement and apply driver-local
 devcoredump
To: Zijun Hu <zijun.hu@oss.qualcomm.com>, linux-bluetooth@vger.kernel.org,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 Marcel Holtmann <marcel@holtmann.org>
Cc: Zijun Hu <zijun_hu@icloud.com>, LKML <linux-kernel@vger.kernel.org>,
 Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
References: <c1795c56-2ad8-4ef2-b197-cdfa4eaf93b6@web.de>
 <20261228085122.3642811-1-zijun.hu@oss.qualcomm.com>
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261228085122.3642811-1-zijun.hu@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:dkHv3GIHxxEAjVC3EeKt4qwEir7akf6QUEsRP+h7RV4uPex/cNH
 AsmkcZheqm1XWJ1cBJeXR0CGDqL0FIGKSZXi9ANizLhUV73/1AFYmHbSOJJVHbmuRf88due
 8qEYNUUHwWUjdnejD8UTapnSnBe7wp8Bc4rIsMOxZH6YOkY6vLQH6t+uTAY8Y2GWxlpIv86
 LPtNxHAe23zbVO+dZrRiQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:KfJDdL0ehOg=;0EgBPywaDENOTnzEaCrLxnZxXZj
 crGs9GtABfyr6LQsTNx6tEG7joot7xBB2z5IQUmMSjgTXFaKOBUtaIzX0C1cEQPGqJRC0UCnD
 bC87eiLaCMV7sSEDp2xt3mGQsYZVE/aB2EqYOuNQ6UNbgGt27/hHv0F/Agfm0NtSfQnIPwdys
 /jNZ0v+wArIxDHfv4Fb3jnYq9v9o6ymBnwQ3DBawFZeGBy4oB5ba2NkWDEmIUXRIvDlNq7kph
 yRpmUxdGFI8DnkfzhHblEeFLeWavnxyDB3MIg++N5WHc3a0RI4R3m7E2K59fILwcabqMj9w3e
 0OTgx/hhf6dYa0qCFbK2NqlaSsNinXqF8H+SgHAQrwRF8mCFNVFW6rzE7yLW681+h15bz9c2j
 dDt/f9h2FSil4SxI+51XqsKRgFOjbDDnNHpzy8QK59eGRJT6GJKuv1ROwpoPQw9enEysSpLXF
 CZ5StDVgXPlf4mCXdh+EWmjB9uWfHFUT9nalVAKC9HAgX+kTV60fBvSxfKH36MScWd4YLaXEf
 75RK4dIpaI4Vx50PbbgAZzN1HuESZR4HPv+RfTJr2syqg8RvMxSno0KVjPJDAAdj94Y2LrnjK
 1TDqpHy6BZ1mjb7iFk9G5V2h4i9FnTIjWk52zUKiuBQKw5IZ9IF0WeFPglGaqAmUkmcJ8FBaS
 7hlxYv2V3xZ9ZA7R5YbjgDN7q4ivVK4efUHJmWcWLjiL4sPHENL5KApRPnX5EsLnXedFxEiC4
 xX2m8ELzHeYCWxxC4/sROct9hIqTEddpPa+dT5z3+DHBjWQCSblqPWTiBUUlaJj8HyTd6h7FI
 Hqc8c28ufiZHwZ5rRaquo6TuTijXZtsta/uqBV08xz7GMx/j8SZHt+mbcFyHl7dw1SAqKk3vA
 Ep+I4d9tmkoSjixVWhG1nzqRwsCEd+KP7NvSNYs8PBQHma6aRl45tIWU9eVB2/0p/z951YlNZ
 JTzSxTmboFRCPqF4EnUPN9+R2tmY6OiRqN5CKZf+KWxC7Vk9xGMuGBIU9YQJBM0iS+2zfoj4f
 9BxZFhePpYoj6DXu/+nt1/8c4bR/pmxoHbJr4rvfaJs1ldxWDMyO4hX7LwoAKeqs2YLpSAdQy
 b8pabHTvrXDFrkX9aH9Dbmp3/n7DnsjdZuwm3SUkCsnZIpE6abW8t4YIANyTdJ/x2LOB8s56p
 63OtL8WRtXFcU29ZA95zg/yxaNEujkLvGFtqhw5Pt+5/+/l8YqeVr5oO3ap/bDlYlTuDzY4Pq
 hRWB3gnL1v9t7sna/4pYjDMazD8l0ureVXxiHuljuLSfBoB/YLMYHoEdO8Fc0KS9S3lYL+XRg
 BIjoAtbzFN7r3nOYkJ9qTMX9LgD8ZOtw33LG+2KEuVqypnWdCwjLg5VTkiihhZI+0W/O5f1Ea
 IwIzc+7zUnRd3ZLiIq327fs1BgkLN2pD5CTWy30Ndr03cnifYTmXxdlFTtxyhyw+63LdpFm+X
 SYrdugNjIchxffJxf2Vw6x2kOaV0TGTWAEwGlejdKpTg7I+UomZBqFP8b1fR++ImA4bmPfgC6
 r8gWTw0RLp39bWpFVAamDvSJDh2tod3ozacCEeR6TPGasAsTjRM1jDlsEqmy0zrsgh8oqyjaz
 28m1xJJbF2xiJ5mTeJ9fP80NZ/+rPY5gm8V8PsW4RmoNCrhtfjKniKbJbYm6IdDLduJuiv7ny
 yoig0bp5pW0Qbcyx5o1n1xIqeMVhc60CTcs8E9tuurN74HrqVd8ewmDJo1xKqwmCjSfzgG61u
 UDJa+7y4zSGNu+AyEPBNSz9/+zqAv8m6tdpj78xP2m2PjlOhNX3tThcG16e05RfEquMIwemSe
 Ri+ixtP72CeebYpV7ooxpLvZVyQwvV34YXApSwBDoHkhqfXmSXof2sI0ya/JTFxV198/6ERCY
 I9hqzRPH5zzVoockrfsnFUCN9JkP/Wl0+obld1WU9c9qJkGHkEsZgeER4CnJNuvzG3hA9QXxH
 Sfh8OpAfOvruX1vYqkIO4jbWSRtCkkHwA4b2dDkE4bmGfZpk9wGTHX3kw/CDiJ9d2xCyYuubs
 E0d14xfDBUmtJf4sZ/OvnsBNbVNMtGOfCB1A4qLjqluZzCgiJ16msM4kUzkTBpIa6XiCLE3RY
 qlb8QL/iSSYTR5QGYPs64ZXXSY9AUHAADdoqH7GT4YS06Vfwgw25YyxF4sgl2ZR2bGJhjxgE+
 juzWjJm9zhrgyRDa9X2SLzeVXr9BPhuigM2Cre7lpocf/7gjnDSBj8553LFMgqsENLPNDNQVD
 cNvOaIwQRmzIDUcvBUr9wvTufnLesd1CzyJcPY+b3ydQulJFupw5Myz3SnShaty4Hr+B/1oHr
 7vkThJOJrDc/JFsFADxM3osGjl1YVnf+ugXbQuaB4vJ7Ejl6I98D/pf9GETTf0r3Ws61HKODG
 RCEtfXuocJ/MdLaYjgLWeyvjCfWk/piL9naaOLP/5zwNtPMGpIWmZnJGmR7VyTSUGZ0Fcd/6B
 unGXuI/N5AlsDHEgESW1xhRlh5YScvofGwyhn6sH2HQWxJjP120NDHVtS3MG/SK8yOpDBx14V
 repnvgXm7WaO0IUw0mZtLJAmqMadXt0l1NPZCm3oK/Pi9J1HDfwbKrPY2sGaCCfk5EO477o9F
 AOXMancP7a00Npgvg7R6p7KU/iOMwXHlJPXM4VpWBo1oHkQJaAWM5GiJeDaPStv/wV+VZRlsT
 yPwzcD93TwZ+OiMYF1F/8/0Tyqs+W1aAUhGnsXhUOWb1mIx2A0n07MqP3g7p+ASkmh0XFqxII
 +KTcF1xtABpeP6MTaUN6AWTqpagQHth429HjpdMscWvw8eXmrc9yGBGrif8TV5dEWG/fUPW8o
 xmbEzgKejswkeWJrOin8CP81yrxexOsg4P/I/y2RJA5X4hbtcsjKcpWlK7GYDaKmn1/Ij1BOO
 W/W0C93UQEB0vdkjqKaScP4qzSlR3djiQoYsjk0JMRALDGpV1pb+C2FV2i/JOyuOxr250B2i3
 Hxkj4ZWikvDQvVbBRB3juyOpATzEwDeZIgCCWmMSjZlcdd8xe6XSTqJxPhKeVx1KQQi17qj6M
 k0Cdt9qn7A7JMttY72k6DlgyPnabiIEkv1a2faG9n8J/sJrEf6tSTdpOdiQ6R4ZUcrjSLM2OS
 pw4CafOKLBTdsBmQzBjQmy7105RWgcylI9XOphjSyvwRbtcenU+gKoppveKCirl3Uo+tKBmur
 FSZy17dPEt3rf0rgT9HFdqGH3jFZC6gY8CgIMLlAqn3lDY8KnMg2iMEwq9P9mNXYaw4W0hCM9
 UqmVsYFJp/JgpgCyn8VaE4Oi3Tnp+3q9Vn9djnhyiYfnd6dljxDLW1xCrLV8TH7SPkA1OTgZZ
 GreHliFw/V2iaQQsATlXyV90jYzJvkWe+dcNQ9V3DGEAP9+O+sxvp9N8stc3J7bqNfLhg3qwq
 gon30f0ozwg3RyfxpuL97/icQbXYCgccNIEIdA/S0/5ytPIZ5aQ5ZeTjZjioTM4KUquZtB5EE
 LWJecdL2fYRy4c5A8eFuwfeuj1oXsKgeR9p8CaM2MXq34RTwWOavD0nD+l46wLInFifUkJfjr
 I5K1vb/5mk0Co1vfhsT9Yy2tPoq4E3qxW7rsAuPLPUD9idOlJOEJ9lQ33fYLA8ZvUWvxIBb0Q
 o5PUfpvdq2N9J6nL4LHfs63hksCssgsxdFfgT6D0QXPei/Vfm7GqMqfubPBgFsUbkvc5xicSr
 JKPHBAz2ewgg3mYPgGpDHZ0zBd06obO2OUrD/YTXX1XWAbLfC8afV5/bgktmvrJjIXTFEcUEg
 N/eT8ABLDUlvcux1XX3X1HUdAQFfDCYYPrK1xLvoW69d17N5qwcwEDXA6Jezx3kR8X1fUMRd7
 ILe2oQfxukYXjOoiTyni+udsSr1yIKy0Xd+bUFyf5OnAmoTXWvEmvTdVe+wjfe+To7iheWJnM
 KCPVpLLdcKtMcGdm0VjA1r4yUmme4YCCwSMoVN9QYIH/yYEtaE6D8er7UssNca49xmBCd276O
 2cc5mHlVduB1hSZArdLJm0BqyCZLatT9hi29wvNgRq/xmtIdEsGCGiupcO32QmC8tfV07zq0a
 WwQiWUAXLGUZfUIlxIMD9QpsA6O82Lh7sA/n5PuCuEjEKY9FZYVwNB23ZHMk4BDuix2rUFj+X
 2xW5xLHF5dR0+v9nrE80X8MnNSmHDrhwiHinah0YfZXs4KOkc4Mfvq576ao8FkUyZbL9H/KOk
 g2DGJkTCk4Euno9PeyuUXAJ4OzQ8a248XHkHwnxNOq1CZcLrsfkS7dBXrxR+xynd4tYvDUef+
 KXOoH45njnYnu8NVuzwuCKsE0XcVp6HW8FCcr1uwC2HMM9wcwSfdwHeaMe3jMcc5iP/cjgmjj
 CNO2sRqxhF0yrzCwt9otniCRxxYIEWKSJN/eGUqoDKnfcRe+DCYAX53+CYzwclkb+uTMbCcGI
 EMJjFSw1GGibKjD4cYjEtY4TTBM63+b9Pwu0ajiKe3QZSPQM4xypEDBX4rSF/LI6/2mtmM158
 yS1YDW8U+jDwbUtyvwLuKv3zJrSsfkydTG0QpOI96dOW/SXmAcfVyXs1rQ8ZL5ayhMHPxqlIB
 ZGgXL0u41ibq7gmm+DPa+87Yfbo3RKEiyCHgn3WirvV+2UGiWkxjFO33BFRc7aXz/CL1Tn/Qi
 GXGOAF9Ctfym4uKBIst0gjGF6ZuW3jU6sdscsjKKzxB1YwEr8kTuVWPQnZx8wGxv2bPX0RdTX
 zSQhHHXxD+GQpfd0x+CKvR/AF1aAz9sPVMfdyf2lFz1fui0EfA5AztSF2KAObYo6xb7t2Jz5F
 0twiZ0ySZtkatw8MrQZOyZ3sgLD+PjXYRBP+8K4rsXkpr6O3hXWjJgqEnqDB0LkDBfOyVZYZl
 b5l2+EGPkK6/DwBrXfiTfDRL5PW4tFyAE9cV/IHEfzdF+GRHZkcKgLf9/TsQ43BnAjueK1Wnb
 a5MTQkBNbeYjewJ0I3pIuT/BKCB8EpoV0gqY/EJOjzsO+/rIy+nxzvlK1rVfS2fJKyY54stDL
 rfpW9SgHD6Zzw3xzo2ENccaUUDX/soHWIGl0ilhaTzZiSl1gjkPE9ZCg1voQbUxm4BNgGVb4f
 udbUQVA5Xaxuw2rTIVpzgMM68ej5PFu916Upr73VgQA6PwFl7aQDlDAzQ5SYLqhwjeMfFet6N
 jti1M+pd1dNOw/zjaWmydu2VJDViuiC4rL9HNSzjlmLb/CIqnJF6aDN8I8S9cfWdtO0FpTpY/
 YDmd7NkAbU1i2w/ezs4FTzJStTj43GpGVGJGEzBXmOp+rWUrF8CtHz8SsErB/lKQeodI1ZhkT
 RcykuSU6nqd14ftDSu0ETr77YiaKmXPI+V+cFaiL9FkD+lBnReBFT/useAfVzNOrsYoXqEbuT
 vesUCcYghe0U0arnnrg5S7L8vi3xGE7PGpYeQUGx6oYuYSHGsT7muNfE7kcJ/DJJLpyG0w+/1
 vDPYyF/IGRqldmLMSQ5HN6cdvj2sW4LZ7sRKpyDtFoFyAGvvxqwD/GCdzFpfVUvOArt+IQosl
 fVbvbL533MRAmo2N6kCuqpI9ZQ5DwY2hedYvYMED6kVLm+jOoP1kEaBInYkjWxnVoOmNfc+c2
 uYPxs6Z9oPibdW02XWGk6oA+2XTn9US/to0vbjGfCd1lPapVSxPF5kItPIn+eRYmKqxtPO6IK
 kVB1ngNVFCqG4ZGWJoMnqFdAmFY/11w9uDu4sISIHZfy8Gmgp7ciqAhk9t7fEWYiZztwIRsLB
 T2eZZUk6Qqs3H8lOjZr0HOwKgotfQ4CUB7SWCGi1xAFEKRdwM69zReXFOHgdDiGAz97VJx1Fn
 92t1Y1p9m3o8TjRNgD3LhCwiJW6vg2PkolftVmYZo9GEiKKu1qXAB3M1lLuJVr6LR0yb1Q/U0
 KVb09lx3MqUxfqPfl/z453tnJardF0eS66NlWhLzh7VRiOxHUvEh/90njmFPt/NBGrZwHaYTJ
 09tmmLR6FVfIOXrAx4nVG4nZmVl6wED5P9tL7f0rWmcdoC8SoBOF/DyoOkiYKf4eTzdqoPz1U
 9OqatM8SzDQA6fNN1JAXK8wETcWgTMsoXWr4g7//Voa4aEAy/+Afax6awZUgukwiyNDpbs0vR
 YqfETi5LJhFJdWpnE1ZzdQwq2AMjvT0AACMyueoO23V/6hwFtAfnfWj4D7uAjQpFZABWbWq6H
 +gVzidZgvbYFGImHehTJ4pAPG83OasnjcH1KcgCt7c4HK+4+StxkuDy/N/wYpIdujlipHkB4i
 fP/qDWpftll3A7ahEGNy1aS5JDMcfy90+CSbK3vo7vQf3uFjdTX6dJcWqvoFwQy4dl3hsMIlT
 W8WZM6iUKk2bb+CneVvaH3OnNyoTp4ReJmcd8CDMsiRjJKTRqb21F26iXtpphocodQ+IF54HK
 wIZR+YteV3RVqetECpaoPFzzBoBzp3/1Br3EWIZSPn04MzOeklT1/lP6DuTHApDUwnvXz98bK
 WlaLC5I7yoQnK+q8Mo4MR8YFNIq1r8nycQtpSYhq2TEb8BOjBSx1fp1tAqDf8ELRZm6TldQGw
 ib6lznNfF+mx5by/fVe3KWiWcr++u92bHGHZE1fkhOKsWRCZR7gEZnm/7KQECtx9AysNUr/Yu
 zRCZVigSFAQCnLU+bWLaM2bGiPQ7KZ5yuJ0bIRfELmjvVACQsuN9H/n0YKZIBqvOHTf6hIsO7
 wAE3PM07zUuuv8rUZ1TSStJz2MT9HQRHMnUYE1tFiCPLZ88IHOeGiNnot94R+uXcNm946hoX/
 U9fF7VShMbf1+GzEE3uUikXVCDFuUf51gvaGnZTW87YIvcPMh8mymhVdMQtko09motJHbcAMv
 THlW1qaIeq+m+tHnYQ8ijRMMA3/BY7l5WAQ/BGWE5ph+0ZKRUoBIWmg7+JPWAi4TNGz+qgLLG
 Z92k9KsC/ihsTmT1yAdXkG4K0nLoIb41BASMq1Q7CJhAjjqHyUIb2IYGRaAFfH4oAH6rSxy/r
 QBrwlDxQzt/rgHlqU3AMqqUuep7X3pkcLEtQAPDQ65hh0XGba0Hu3nn5JTROmYGW/sEmB+v6o
 wzTQXC1pQIsoa693cOfKECUfFdphh6z3pkYZLcNAc/XoBJTBjykPUCL2D4pZMpE5U+2+XzUjG
 OW5cvyNAJlaO+C2qZatZPp4YTZxNnMs3LXLKLVG/NapilTsheb+zwEsjuCYjpFjyulK56zejD
 qaNOk9W+lcRgF2szsJPGC74Tiwu3zPhfmUdZUBaJTFgFGJQg9vw/BcnJy/OcDrA0VvVUz0zpN
 h7OxR5mwZ9P4+B8f3u7fcEV95g2vrEtPHx4B+60K6ceAl+wfyZLNVKC4PD/urAexvszYHU60F
 3/Y0jYrAsSFgWyHylge6L57f

>> Would you become interested to apply a statement like =E2=80=9Cguard(mu=
tex)(&qcd->lock);=E2=80=9D?
>> https://elixir.bootlin.com/linux/v7.4/source/include/linux/mutex.h#L253
>=20
> No, as explained below:
>=20
> https://elixir.bootlin.com/linux/v7.4/source/include/linux/cleanup.h#L14=
8
>=20
> "Lastly, given that the benefit of cleanup helpers is removal of "goto",
> and that the "goto" statement can jump between scopes, the expectation
> is that usage of "goto" and cleanup helpers is never mixed in the same
> function. I.e. for a given routine, convert all resources that need a
> "goto" cleanup to scope-based cleanup, or convert none of them."

I hope that development interests can grow also for further applications
of scope-based resource management.

Regards,
Markus
