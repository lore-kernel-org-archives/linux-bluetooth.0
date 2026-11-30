Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035173;
	b=bS1DlH5gWcgvarh2lYgOlsIYnVoWrMRTIsACoOhHaJ2xDKnYkYXb15vU4d3OGhyX0VXK
	 sI1FX/cQltKDNYnScLyvZBUAHWTkIX1RmoOFgWyuwfcNGvZbQ2ibbH1VmxBt274iQhqyz
	 lXeQD+lcGEnNrHgDUaPIklJS20bh4JDP0xbWGllC0oWYE5mZ82YrWTbsnMriTK3yY4saK
	 KZlo8MUC5+QyfLBrILKQiLIXKQP3uKg8/F87C7G0iRlS6hr9rUG1KgdBrg3PJfrCELiys
	 E7784PMbPr+yDGeJVAK3wONUN/rAe4BNFrfs9eo2BuYVfIzIp2Nj5ZMrg3Z+JSxeOZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=yURJlLmbuRo63n+AIpmbwtkEqlqTyifC+TJ25PkIXxg=;
	b=zRSxHS/xkNjwCyPsQhSjUS5ZQYGgmTmoSlcVl/MDUpSIUzAlZPwqrnRyX30kJp2iWgHn
	 60I3UJ3W1tUezYlo98ARIdmlruTyvnpQ2+Y9+rA7Vc8+cK6DNn/KDILEuD1ygY+zbpjbb
	 BJQBp/Qod+oXK3ez1YHNlKPn/n0wbnPoCCxcPTFbP9Huyos9LbeZ8bn+jueA/NVFqpVkG
	 GwBBMM/R9nsBr5WpB96VkiRFJvLTPUws7hpA5o62tAO2p25spGGiGEU65gqKUN8bij7lx
	 +YPINbiSWFgbw559upU6QuwNN06X3SiO+GjcjVV4qccy4Cdxn50em6MRxldyeNT2BPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t8kh9n0B;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E65A0606A31C
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 10:39:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E65A0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t8kh9n0B
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-4bd734cf350so5855949fac.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 02:39:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796035172; x=1796639972; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yURJlLmbuRo63n+AIpmbwtkEqlqTyifC+TJ25PkIXxg=;
        b=t8kh9n0BUZ3FLGdcWQ8DHUF3eK4E8JAiBw5jtAzAkT4C5VgaHXMIV3HYURiwmJQgPW
         gAp0aTLBW+LAckpnQUpEIAaOFSu12O4NEDNufeWrMbHh40xP2ic26eZMRqJBfUGpxAFG
         9G6zH/PCWi+f+ScYlzMeVzKv5fldYBxOo8QlaRShAQXtWvmApBQUZ6KH5nJYpHSyt1dk
         0dE8wWnF+NEv+qXvrtZNcAGqwByMps6bvhBnObzuo931OmZ3N/zeimTAPDoj5IbI0MUg
         TC5yXbOVGyO9SP4m9qsGXAmpCQGbygPgGhtcNsZmSQ03YuFhdqVShpqYQSaddVU9s263
         wyIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035172; x=1796639972;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yURJlLmbuRo63n+AIpmbwtkEqlqTyifC+TJ25PkIXxg=;
        b=tOXqisi4jgtTnyq2411nlGLwZcER/SG+J5rzFDnmNVogXdzAMKhj3mFpT1OQGmiJYb
         OgXy2qcpc7RVT6lZgu60wxcUpohb4kbtE3j6V/12napN+K/ZGlTcpSE3DAFNC4jRvsHa
         mSXWg5hL2KJ0syatEhfOdihaupRXfA2cUSJdSIhGckE47byAjOCUue/Vv2GQYsqV6DBQ
         r7wo3KFYB6xMJYqV/h2Vo54aoZjWLFmd1j3qznvyMByaCGRtp2yIDxtfID+E3Lh2vaPF
         5SdbSFqhTo3MHbhgxNggBRgzLDw+NIdeR0CCAI5Ol78tahoFnREh/FCFC5hKEq3zhDTW
         mbCQ==
X-Gm-Message-State: APuU4Z/Boki2lfJGiPsoO+soEnUry6+QyO7diCeWb66nG4lU985CXt8I
	aQQJ8RCMSD4U8zf+HUwVCVaQzcPAtz5YR9yblFL2CgEd13cwl3WI81K+U+NXQA==
X-Gm-Gg: AZFdTZezmefo6IHPI+FcPhePx53wyORphRCw8OclAzaExb2Y99LY7IIbrIYeZJkSoqh
	xhnyHD4YKLebpYArI1ZHFh5Br5W8zYpBUHuTD3PiiK023nhUzX00RaD7nFS4bgMVxT1PMZ1Yrh6
	/KMwqmxb4IGPTsCtLEb6+L8oPKF5ppqvDKZBAm8wF4xknkYdcgNUNofBTzjr1hxjUqLL3Si/Pa2
	7lzHXGSrDxrzAlxvPnnCVHb51+Uf9/pA5psAxfsmtvWLKqhBgpowC2+KjX/P2zxKbdYBouhkIY2
	RIqs53pfIHXCZzzKx/BNVWnnb891o0iv+t3RqrZWh0itV3jtYiigTD3GDB7hhV/K/ZHVGBThlhc
	FNA3ukDfJzSQ8nHvFaQ2SO1xIOYtY7cAy9WrkkqRO6zFY5itioEO/BVt+5p8OS3etBD3DKsKldy
	GGs3gzDDtZWkK5qFT5KuNLQ8u13nhudv8Gg/jDml1MM+U+Huj4wi6fdJ7ZcJ9pNkwejUjSUE88a
	r0fP/bzEjbjlvktM6XCrTd8mqVG3dyIZPsZbmwDv9HWJFSa6AmXW9lUxSw3A60=
X-Received: by 2002:a05:6870:781b:b0:48f:e25e:e203 with SMTP id 586e51a60fabf-4ca173f9df8mr17528300fac.52.1796035171828;
        Mon, 30 Nov 2026 02:39:31 -0800 (PST)
Received: from [172.17.0.2] ([20.65.155.193])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc60497300sm29968944fac.11.2026.11.30.02.39.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:39:31 -0800 (PST)
Message-ID: <6b0d5263.d0a16cdd.35d7fa.d8f3@mx.google.com>
Date: Mon, 30 Nov 2026 02:39:31 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1197115515458338297=="
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bluez.test.bot@gmail.com
To: linux-bluetooth@vger.kernel.org, mjg59@srcf.ucam.org
Subject: RE: shared/gatt-client: Do not assume single descriptor is CCC
In-Reply-To: <20261130073318.152100-1-mjg59@srcf.ucam.org>
References: <20261130073318.152100-1-mjg59@srcf.ucam.org>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1197115515458338297==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64

VGhpcyBpcyBhdXRvbWF0ZWQgZW1haWwgYW5kIHBsZWFzZSBkbyBub3QgcmVwbHkgdG8gdGhpcyBl
bWFpbCEKCkRlYXIgc3VibWl0dGVyLAoKVGhhbmsgeW91IGZvciBzdWJtaXR0aW5nIHRoZSBwYXRj
aGVzIHRvIHRoZSBsaW51eCBibHVldG9vdGggbWFpbGluZyBsaXN0LgpUaGlzIGlzIGEgQ0kgdGVz
dCByZXN1bHRzIHdpdGggeW91ciBwYXRjaCBzZXJpZXM6ClBXIExpbms6aHR0cHM6Ly9wYXRjaHdv
cmsua2VybmVsLm9yZy9zZXJpZXMvMTIyNjQyMC8KCi0tLVRlc3QgcmVzdWx0LS0tCgpUZXN0IFN1
bW1hcnk6CkNoZWNrUGF0Y2ggICAgICAgICAgICAgICAgICAgIEZBSUwgICAgICAwLjQzIHNlY29u
ZHMKR2l0TGludCAgICAgICAgICAgICAgICAgICAgICAgUEFTUyAgICAgIDAuMjcgc2Vjb25kcwpC
dWlsZEVsbCAgICAgICAgICAgICAgICAgICAgICBQQVNTICAgICAgMTguNzUgc2Vjb25kcwpCbHVl
ek1ha2UgICAgICAgICAgICAgICAgICAgICBQQVNTICAgICAgMjc2LjA2IHNlY29uZHMKTWFrZUNo
ZWNrICAgICAgICAgICAgICAgICAgICAgRkFJTCAgICAgIDQuMTIgc2Vjb25kcwpNYWtlRGlzdGNo
ZWNrICAgICAgICAgICAgICAgICBGQUlMICAgICAgMTEzLjY2IHNlY29uZHMKQ2hlY2tWYWxncmlu
ZCAgICAgICAgICAgICAgICAgRkFJTCAgICAgIDE3Mi45MyBzZWNvbmRzCkNoZWNrU21hdGNoICAg
ICAgICAgICAgICAgICAgIFBBU1MgICAgICAyNTIuNTEgc2Vjb25kcwpibHVlem1ha2VleHRlbGwg
ICAgICAgICAgICAgICBQQVNTICAgICAgOTMuNDAgc2Vjb25kcwpUZXN0RnVuY3Rpb25hbCAgICAg
ICAgICAgICAgICBQQVNTICAgICAgMTEyOC44NyBzZWNvbmRzCkluY3JlbWVudGFsQnVpbGQgICAg
ICAgICAgICAgIFBBU1MgICAgICAyNzcuMjQgc2Vjb25kcwpTY2FuQnVpbGQgICAgICAgICAgICAg
ICAgICAgICBQQVNTICAgICAgOTcxLjg4IHNlY29uZHMKCkRldGFpbHMKIyMjIyMjIyMjIyMjIyMj
IyMjIyMjIyMjIyMjIyMjClRlc3Q6IENoZWNrUGF0Y2ggLSBGQUlMCkRlc2M6IFJ1biBjaGVja3Bh
dGNoLnBsIHNjcmlwdApPdXRwdXQ6CnNoYXJlZC9nYXR0LWNsaWVudDogRG8gbm90IGFzc3VtZSBz
aW5nbGUgZGVzY3JpcHRvciBpcyBDQ0MKRVJST1I6R0lUX0NPTU1JVF9JRDogUGxlYXNlIHVzZSBn
aXQgY29tbWl0IGRlc2NyaXB0aW9uIHN0eWxlICdjb21taXQgPDEyKyBjaGFycyBvZiBzaGExPiAo
Ijx0aXRsZSBsaW5lPiIpJyAtIGllOiAnY29tbWl0IGU4YjllNmUzMzA4NyAoInNoYXJlZC9nYXR0
LWNsaWVudDogQXV0b21hdGljYWxseSBhZGQgQ0NDIHdoZW4gZGlzY292ZXJpbmciKScKIzEwMzog
CmU4YjllNmUzMzA4NyBpbXBsZW1lbnRzIHRoaXMgbG9naWMsIGFuZCBhc3NpZ25zIHRoZSBkZXNj
cmlwdG9yIHRvIHRoZQoKV0FSTklORzpDT01NSVRfTE9HX0xPTkdfTElORTogUHJlZmVyIGEgbWF4
aW11bSA3NSBjaGFycyBwZXIgbGluZSAocG9zc2libGUgdW53cmFwcGVkIGNvbW1pdCBkZXNjcmlw
dGlvbj8pCiMxMTk6IAogICAgICBkZWNsIDB4MDAxMSwgdmFsdWUgMHgwMDEyLCBwcm9wcyAweDFl
IChyZWFkL3dyaXRlLW5vLXJlc3Avd3JpdGUvbm90aWZ5KQoKRVJST1I6R0lUX0NPTU1JVF9JRDog
UGxlYXNlIHVzZSBnaXQgY29tbWl0IGRlc2NyaXB0aW9uIHN0eWxlICdjb21taXQgPDEyKyBjaGFy
cyBvZiBzaGExPiAoIjx0aXRsZSBsaW5lPiIpJyAtIGllOiAnY29tbWl0IGU4YjllNmUzMzA4NyAo
InNoYXJlZC9nYXR0LWNsaWVudDogQXV0b21hdGljYWxseSBhZGQgQ0NDIHdoZW4gZGlzY292ZXJp
bmciKScKIzEzMjogClVzZXIgRGVzY3JpcHRpb24gcmF0aGVyIHRoYW4gQ0NDLiBlOGI5ZTZlMzMw
ODcgbWVhbnMgd2UgYXNzdW1lIHRoYXQgaXQncwoKRVJST1I6R0lUX0NPTU1JVF9JRDogUGxlYXNl
IHVzZSBnaXQgY29tbWl0IGRlc2NyaXB0aW9uIHN0eWxlICdjb21taXQgPDEyKyBjaGFycyBvZiBz
aGExPiAoIjx0aXRsZSBsaW5lPiIpJyAtIGllOiAnY29tbWl0IGU4YjllNmUzMzA4NyAoInNoYXJl
ZC9nYXR0LWNsaWVudDogQXV0b21hdGljYWxseSBhZGQgQ0NDIHdoZW4gZGlzY292ZXJpbmciKScK
IzE0MTogClRoaXMgcGF0Y2ggcmV2ZXJ0cyBtb3N0IG9mIGU4YjllNmUzMzA4NyBhbmQgYWRkcyBh
ZGRpdGlvbmFsIHRlc3QgY2FzZXMKCi9ob21lL3J1bm5lci93b3JrL2JsdWV6L2JsdWV6L3NyYy9w
YXRjaC8xNTAzNjQzNS5wYXRjaCB0b3RhbDogMyBlcnJvcnMsIDEgd2FybmluZ3MsIDY4IGxpbmVz
IGNoZWNrZWQKCk5PVEU6IEZvciBzb21lIG9mIHRoZSByZXBvcnRlZCBkZWZlY3RzLCBjaGVja3Bh
dGNoIG1heSBiZSBhYmxlIHRvCiAgICAgIG1lY2hhbmljYWxseSBjb252ZXJ0IHRvIHRoZSB0eXBp
Y2FsIHN0eWxlIHVzaW5nIC0tZml4IG9yIC0tZml4LWlucGxhY2UuCgovaG9tZS9ydW5uZXIvd29y
ay9ibHVlei9ibHVlei9zcmMvcGF0Y2gvMTUwMzY0MzUucGF0Y2ggaGFzIHN0eWxlIHByb2JsZW1z
LCBwbGVhc2UgcmV2aWV3LgoKTk9URTogSWdub3JlZCBtZXNzYWdlIHR5cGVzOiBDT01NSVRfTUVT
U0FHRSBDT01QTEVYX01BQ1JPIENPTlNUX1NUUlVDVCBGSUxFX1BBVEhfQ0hBTkdFUyBNSVNTSU5H
X1NJR05fT0ZGIFBSRUZFUl9QQUNLRUQgU1BEWF9MSUNFTlNFX1RBRyBTUExJVF9TVFJJTkcgU1ND
QU5GX1RPX0tTVFJUTwoKTk9URTogSWYgYW55IG9mIHRoZSBlcnJvcnMgYXJlIGZhbHNlIHBvc2l0
aXZlcywgcGxlYXNlIHJlcG9ydAogICAgICB0aGVtIHRvIHRoZSBtYWludGFpbmVyLCBzZWUgQ0hF
Q0tQQVRDSCBpbiBNQUlOVEFJTkVSUy4KCgojIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMK
VGVzdDogTWFrZUNoZWNrIC0gRkFJTApEZXNjOiBSdW4gQmx1ZXogTWFrZSBDaGVjawpPdXRwdXQ6
CgouL3Rlc3QtZHJpdmVyOiBsaW5lIDExOTogNDEzNjYgQWJvcnRlZCAgICAgICAgICAgICAgICAg
ICAgIiRAIiA+PiAiJGxvZ19maWxlIiAyPiYxCi4vdGVzdC1kcml2ZXI6IGxpbmUgMTE5OiA0MTM3
NiBBYm9ydGVkICAgICAgICAgICAgICAgICAgICAiJEAiID4+ICIkbG9nX2ZpbGUiIDI+JjEKLi90
ZXN0LWRyaXZlcjogbGluZSAxMTk6IDQxNDQ2IEFib3J0ZWQgICAgICAgICAgICAgICAgICAgICIk
QCIgPj4gIiRsb2dfZmlsZSIgMj4mMQouL3Rlc3QtZHJpdmVyOiBsaW5lIDExOTogNDE0ODkgQWJv
cnRlZCAgICAgICAgICAgICAgICAgICAgIiRAIiA+PiAiJGxvZ19maWxlIiAyPiYxCm1ha2VbM106
ICoqKiBbTWFrZWZpbGU6MTA0MzY6IHRlc3Qtc3VpdGUubG9nXSBFcnJvciAxCm1ha2VbMl06ICoq
KiBbTWFrZWZpbGU6MTA1NzE6IGNoZWNrLVRFU1RTXSBFcnJvciAyCm1ha2VbMV06ICoqKiBbTWFr
ZWZpbGU6MTEwNzQ6IGNoZWNrLWFtXSBFcnJvciAyCm1ha2U6ICoqKiBbTWFrZWZpbGU6MTEwNzY6
IGNoZWNrXSBFcnJvciAyCiMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIwpUZXN0OiBNYWtl
RGlzdGNoZWNrIC0gRkFJTApEZXNjOiBSdW4gQmx1ZXogTWFrZSBEaXN0Y2hlY2sKT3V0cHV0OgoK
bWFrZVs0XTogd2FybmluZzogLWo0IGZvcmNlZCBpbiBzdWJtYWtlOiByZXNldHRpbmcgam9ic2Vy
dmVyIG1vZGUuCi4uLy4uL3Rlc3QtZHJpdmVyOiBsaW5lIDExOTogNzIxMjMgQWJvcnRlZCAgICAg
ICAgICAgICAgICAgICAgKGNvcmUgZHVtcGVkKSAiJEAiID4+ICIkbG9nX2ZpbGUiIDI+JjEKLi4v
Li4vdGVzdC1kcml2ZXI6IGxpbmUgMTE5OiA3MjEzMSBBYm9ydGVkICAgICAgICAgICAgICAgICAg
ICAoY29yZSBkdW1wZWQpICIkQCIgPj4gIiRsb2dfZmlsZSIgMj4mMQouLi8uLi90ZXN0LWRyaXZl
cjogbGluZSAxMTk6IDcyMTcxIEFib3J0ZWQgICAgICAgICAgICAgICAgICAgIChjb3JlIGR1bXBl
ZCkgIiRAIiA+PiAiJGxvZ19maWxlIiAyPiYxCi4uLy4uL3Rlc3QtZHJpdmVyOiBsaW5lIDExOTog
NzIyMDIgQWJvcnRlZCAgICAgICAgICAgICAgICAgICAgKGNvcmUgZHVtcGVkKSAiJEAiID4+ICIk
bG9nX2ZpbGUiIDI+JjEKbWFrZVs0XTogKioqIFtNYWtlZmlsZToxMDQzNjogdGVzdC1zdWl0ZS5s
b2ddIEVycm9yIDEKbWFrZVszXTogKioqIFtNYWtlZmlsZToxMDU3MTogY2hlY2stVEVTVFNdIEVy
cm9yIDIKbWFrZVsyXTogKioqIFtNYWtlZmlsZToxMTA3NDogY2hlY2stYW1dIEVycm9yIDIKbWFr
ZVsxXTogKioqIFtNYWtlZmlsZToxMTA3NjogY2hlY2tdIEVycm9yIDIKbWFrZTogKioqIFtNYWtl
ZmlsZToxMDk5MzogZGlzdGNoZWNrXSBFcnJvciAxCiMjIyMjIyMjIyMjIyMjIyMjIyMjIyMjIyMj
IyMjIwpUZXN0OiBDaGVja1ZhbGdyaW5kIC0gRkFJTApEZXNjOiBSdW4gQmx1ZXogTWFrZSBDaGVj
ayB3aXRoIFZhbGdyaW5kCk91dHB1dDoKCnRvb2xzL21nbXQtdGVzdGVyLmM6IEluIGZ1bmN0aW9u
IOKAmG1haW7igJk6CnRvb2xzL21nbXQtdGVzdGVyLmM6MTQ1MTg6NTogbm90ZTogdmFyaWFibGUg
dHJhY2tpbmcgc2l6ZSBsaW1pdCBleGNlZWRlZCB3aXRoIOKAmC1mdmFyLXRyYWNraW5nLWFzc2ln
bm1lbnRz4oCZLCByZXRyeWluZyB3aXRob3V0CjE0NTE4IHwgaW50IG1haW4oaW50IGFyZ2MsIGNo
YXIgKmFyZ3ZbXSkKICAgICAgfCAgICAgXn5+fgptYWtlWzNdOiB3YXJuaW5nOiAtajQgZm9yY2Vk
IGluIHN1Ym1ha2U6IHJlc2V0dGluZyBqb2JzZXJ2ZXIgbW9kZS4KLi90ZXN0LWRyaXZlcjogbGlu
ZSAxMTk6IDEwMjM4OSBBYm9ydGVkICAgICAgICAgICAgICAgICAgICAoY29yZSBkdW1wZWQpICIk
QCIgPj4gIiRsb2dfZmlsZSIgMj4mMQouL3Rlc3QtZHJpdmVyOiBsaW5lIDExOTogMTAyMzk5IEFi
b3J0ZWQgICAgICAgICAgICAgICAgICAgIChjb3JlIGR1bXBlZCkgIiRAIiA+PiAiJGxvZ19maWxl
IiAyPiYxCi4vdGVzdC1kcml2ZXI6IGxpbmUgMTE5OiAxMDI0NTkgQWJvcnRlZCAgICAgICAgICAg
ICAgICAgICAgKGNvcmUgZHVtcGVkKSAiJEAiID4+ICIkbG9nX2ZpbGUiIDI+JjEKLi90ZXN0LWRy
aXZlcjogbGluZSAxMTk6IDEwMjQ4OSBBYm9ydGVkICAgICAgICAgICAgICAgICAgICAoY29yZSBk
dW1wZWQpICIkQCIgPj4gIiRsb2dfZmlsZSIgMj4mMQptYWtlWzNdOiAqKiogW01ha2VmaWxlOjEw
NDM2OiB0ZXN0LXN1aXRlLmxvZ10gRXJyb3IgMQptYWtlWzJdOiAqKiogW01ha2VmaWxlOjEwNTcx
OiBjaGVjay1URVNUU10gRXJyb3IgMgptYWtlWzFdOiAqKiogW01ha2VmaWxlOjExMDc0OiBjaGVj
ay1hbV0gRXJyb3IgMgptYWtlOiAqKiogW01ha2VmaWxlOjExMDc2OiBjaGVja10gRXJyb3IgMgoK
Cmh0dHBzOi8vZ2l0aHViLmNvbS9ibHVlei9ibHVlei9wdWxsLzI5NDcKCi0tLQpSZWdhcmRzLApM
aW51eCBCbHVldG9vdGgKCg==

--===============1197115515458338297==--
