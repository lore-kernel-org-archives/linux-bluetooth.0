Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798295623;
	b=S+uNq2FgZ+j8KlAcyON8Y9g1+YNk6drm9FSnxMZRxaYC3GUFQBatjvP+EHaAsz0a/K1J
	 Lzq/hfeJh92pa3ElY9oGG2SBvGt/16oRwPn1qjOCQwBSzhc9r1LENqI6ALC3MdPAGAaDs
	 AmoveN6gIdPWC6aOgR4IvljK8chvA743ndejFabiqP9UVGbeDaVkPbkyEdPqLdUhGLnXu
	 YDiDaU1IjXZM7D1mq6LzTX31x24ujvJGIvcOr7Ol2bFyUGheWLLLhMUntwo/bPRpJp3Co
	 qMHa0BzmbkfBXqVpKmWOVgJYtifTnO8jGSdYkWBUdRi6fJV+PfapwXrlbTLN5iOslMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798295623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=l59VxloLSj7KZQ7bPwumKXVFP2orNL+VyB+59bS07w4=;
	b=A2q+NzQilt4AEASld9WiaX2I1VvqCuVo0pWOifGwEaT05j2Ni/BvQbbci9rQp2R/j+6O
	 4eE9PGYA+KOobMw93OS39na+cBSs68OyD4jsFvGeEuCb+zA+qk1IZsj+UiCeKyH/Z++9W
	 EKa/UAXxBxtY0XMADTaNOI7KcuoatC1kRJOnEHrB+QUU6a2JQ/MeQcMguFDpiTjpF0AEw
	 c1OHe2uw10Glf59gpgh1qeisFU3jGrhYdBhvUgSRMSN7lC4cf7nnPkdXu86NEnv11nfh0
	 CQHiTC5eZPHPF3cmlZgRjA1Zcn9052k2X3S5s7GoT/+UyU7wL5ET5MFla3ljOeCqMGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uHuDf0ws;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4407606A32D
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 14:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4407606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uHuDf0ws
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-56036ab118dso53841771cf.0
        for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 06:33:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798295622; x=1798900422; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=l59VxloLSj7KZQ7bPwumKXVFP2orNL+VyB+59bS07w4=;
        b=uHuDf0wsLhv6Q+UWrstkOkE6IXEf4LF0HYOSNQbH8gUlfe6eJ+J//HGcn2dXI/Ti9X
         d8tDh84FT2FXydUPERS+bdMp5GJCtZpK18VvUy2DSiEpxgEtKNuri4IVSNGOW+ardTWk
         MTGbocuTEYFOJr+9n/N1qcN28whGvFgRRt5GeS8NhRrA6I7fDmusUy08BNeyzPdanFVs
         MyMnRVIEzA7igHYd43H7+oWsYr29Z4TvVZsC6eTZ4kyDq0WW2W0Rs+MTNBZkK3FYpPWk
         P6kA3rO5TnDWgXFAukBSxiXccY3t0GQ05baK3J+iMjt2KozABqun8xsyB4rDEczWDVJl
         NN/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798295622; x=1798900422;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=l59VxloLSj7KZQ7bPwumKXVFP2orNL+VyB+59bS07w4=;
        b=Zhm+N3C2tffeixqdAQGzmaDZAdVVGjcona2rf1zluuWbrGD8BsVmotep5LT1/zRoEX
         CAD4O9/JJy+ojxBdwkU18YXZ7a7XqOthF+aCNxLlijA20skyTLd6OKH7/emZVM2Ck8ke
         hthKT+oAT/x/creImNV+7O63DFB/W96NGoqt1pN/4NdXYUWJfxHhMcZJVbPkV2KYjLd+
         NbnKI4n0HOz/fk5IGW1pVOzGP8uzcd6TBajsmiOhHcoDtZ76gSz/PlbpBv+llUV5qCxV
         Z55xF+ARlvFhMYpGdOSPOSi2goT4YJoPfrzUSJCGRYLBoqo/lgfK6bSoPgpYgD32Qbds
         yHEw==
X-Gm-Message-State: AB4q+uE9DyXYjVC2eeyIpf3RP2T9uP7Xnrc/0657ZICcy/46yiiSZUlu
	qKMu0VpXGFUrBAWPen0a9KpW5DSldqAW7kIszrI5q2ydXgJRch+ek+EphKxZIQ==
X-Gm-Gg: AZFdTZf6ncpMfQGamwc99/QD6244tgsGapLnO8oC1KflXRZRRpV9oSDinfqdjhM8g1Q
	HocQBJHYfDW1pn+6+lUzOAWMRJTzgFWYcs3y6q1uoTLbmpgSqCnXprusC5P3PJgHrKRsljkpUqS
	3k0pMYEWLTKup2WWDslVKVa8VvEpbIfkDSm3yes+QK81Xr3S7pUP8aUttiRxCNEHEX5MXYzSzz0
	zA4Bw1jQu4qrV+tTaOki2waxEpN8YktuDrsyfZqM9tuhjoB8bbuWjI3SfIe0omCm1mUitx6AMK2
	UT/8wYHqyuMD8iCksnQCT3IgS/7dyLTx2frqYt8SndDhFL+wOFh6xVzfG8MdY6fxjfFv/iF4h9V
	l+eY/eLAwRrVhg2dHPqZ6idOqXBQ8KbUj88wbzvtw52XZSFQcKxcNELvPeAQetPun4TfwsF9PQH
	cEjwyGD+cm5t2tiwwb8yvlaWAf9a/J3VUDUXZgOJoAvC8EDRPp6YIHIzXHcgEBAPqY5GWLgZFC2
	zfu0OlfLPDbLaF35w6iOZGQGNfBSoMWuMl+pSlQs/Ft7vgKMTOjqJ9BlxK3fagM7bABHWJUwk7M
	OopDTko=
X-Received: by 2002:ac8:5d8c:0:b0:537:548b:77ed with SMTP id d75a77b69052e-5608cadd84bmr254116131cf.30.1798295621624;
        Sat, 26 Dec 2026 06:33:41 -0800 (PST)
Received: from [172.17.0.2] ([20.109.70.86])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-560a48b5af2sm83459711cf.28.2026.12.26.06.33.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:33:41 -0800 (PST)
Message-ID: <6b2fd045.71588ba4.167c8c.e5b5@mx.google.com>
Date: Sat, 26 Dec 2026 06:33:41 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8851229439593077504=="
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
To: linux-bluetooth@vger.kernel.org, danish@medios.digiscrypt.com
Subject: RE: unit/test-bass: Add truncated Metadata test
In-Reply-To: <CAC-O7y4JF9TVnJhXcAewZGmO6b+BQfFD+WegOXw5pVSaBfBVDg@mail.gmail.com>
References: <CAC-O7y4JF9TVnJhXcAewZGmO6b+BQfFD+WegOXw5pVSaBfBVDg@mail.gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8851229439593077504==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64

VGhpcyBpcyBhdXRvbWF0ZWQgZW1haWwgYW5kIHBsZWFzZSBkbyBub3QgcmVwbHkgdG8gdGhpcyBl
bWFpbCEKCkRlYXIgc3VibWl0dGVyLAoKVGhhbmsgeW91IGZvciBzdWJtaXR0aW5nIHRoZSBwYXRj
aGVzIHRvIHRoZSBsaW51eCBibHVldG9vdGggbWFpbGluZyBsaXN0LgpUaGlzIGlzIGEgQ0kgdGVz
dCByZXN1bHRzIHdpdGggeW91ciBwYXRjaCBzZXJpZXM6ClBXIExpbms6aHR0cHM6Ly9wYXRjaHdv
cmsua2VybmVsLm9yZy9zZXJpZXMvMTI1NDEwNi8KCi0tLVRlc3QgcmVzdWx0LS0tCgpUZXN0IFN1
bW1hcnk6CkNoZWNrUGF0Y2ggICAgICAgICAgICAgICAgICAgIFBBU1MgICAgICAwLjU3IHNlY29u
ZHMKR2l0TGludCAgICAgICAgICAgICAgICAgICAgICAgUEFTUyAgICAgIDAuMzQgc2Vjb25kcwpC
dWlsZEVsbCAgICAgICAgICAgICAgICAgICAgICBQQVNTICAgICAgMTguNDUgc2Vjb25kcwpCbHVl
ek1ha2UgICAgICAgICAgICAgICAgICAgICBQQVNTICAgICAgMjc4LjQ2IHNlY29uZHMKTWFrZUNo
ZWNrICAgICAgICAgICAgICAgICAgICAgRkFJTCAgICAgIDE0LjA0IHNlY29uZHMKTWFrZURpc3Rj
aGVjayAgICAgICAgICAgICAgICAgUEFTUyAgICAgIDE0MS4yOCBzZWNvbmRzCkNoZWNrVmFsZ3Jp
bmQgICAgICAgICAgICAgICAgIEZBSUwgICAgICAzMzkuOTAgc2Vjb25kcwpDaGVja1NtYXRjaCAg
ICAgICAgICAgICAgICAgICBQQVNTICAgICAgMjU2LjIxIHNlY29uZHMKYmx1ZXptYWtlZXh0ZWxs
ICAgICAgICAgICAgICAgUEFTUyAgICAgIDkzLjg0IHNlY29uZHMKVGVzdEZ1bmN0aW9uYWwgICAg
ICAgICAgICAgICAgUEFTUyAgICAgIDE2NjEuMjYgc2Vjb25kcwpJbmNyZW1lbnRhbEJ1aWxkICAg
ICAgICAgICAgICBQQVNTICAgICAgMjczLjIzIHNlY29uZHMKU2NhbkJ1aWxkICAgICAgICAgICAg
ICAgICAgICAgUEFTUyAgICAgIDk5MS44NiBzZWNvbmRzCgpEZXRhaWxzCiMjIyMjIyMjIyMjIyMj
IyMjIyMjIyMjIyMjIyMjIwpUZXN0OiBNYWtlQ2hlY2sgLSBGQUlMCkRlc2M6IFJ1biBCbHVleiBN
YWtlIENoZWNrCk91dHB1dDoKCm1ha2VbM106ICoqKiBbTWFrZWZpbGU6MTA0NTg6IHRlc3Qtc3Vp
dGUubG9nXSBFcnJvciAxCm1ha2VbMl06ICoqKiBbTWFrZWZpbGU6MTA1OTM6IGNoZWNrLVRFU1RT
XSBFcnJvciAyCm1ha2VbMV06ICoqKiBbTWFrZWZpbGU6MTExMDM6IGNoZWNrLWFtXSBFcnJvciAy
Cm1ha2U6ICoqKiBbTWFrZWZpbGU6MTExMDU6IGNoZWNrXSBFcnJvciAyCiMjIyMjIyMjIyMjIyMj
IyMjIyMjIyMjIyMjIyMjIwpUZXN0OiBDaGVja1ZhbGdyaW5kIC0gRkFJTApEZXNjOiBSdW4gQmx1
ZXogTWFrZSBDaGVjayB3aXRoIFZhbGdyaW5kCk91dHB1dDoKCnRvb2xzL21nbXQtdGVzdGVyLmM6
IEluIGZ1bmN0aW9uIOKAmG1haW7igJk6CnRvb2xzL21nbXQtdGVzdGVyLmM6MTQ2MjA6NTogbm90
ZTogdmFyaWFibGUgdHJhY2tpbmcgc2l6ZSBsaW1pdCBleGNlZWRlZCB3aXRoIOKAmC1mdmFyLXRy
YWNraW5nLWFzc2lnbm1lbnRz4oCZLCByZXRyeWluZyB3aXRob3V0CjE0NjIwIHwgaW50IG1haW4o
aW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKICAgICAgfCAgICAgXn5+fgptYWtlWzNdOiB3YXJuaW5n
OiAtajQgZm9yY2VkIGluIHN1Ym1ha2U6IHJlc2V0dGluZyBqb2JzZXJ2ZXIgbW9kZS4KbWFrZVsz
XTogKioqIFtNYWtlZmlsZToxMDQ1ODogdGVzdC1zdWl0ZS5sb2ddIEVycm9yIDEKbWFrZVsyXTog
KioqIFtNYWtlZmlsZToxMDU5MzogY2hlY2stVEVTVFNdIEVycm9yIDIKbWFrZVsxXTogKioqIFtN
YWtlZmlsZToxMTEwMzogY2hlY2stYW1dIEVycm9yIDIKbWFrZTogKioqIFtNYWtlZmlsZToxMTEw
NTogY2hlY2tdIEVycm9yIDIKCgpodHRwczovL2dpdGh1Yi5jb20vYmx1ZXovYmx1ZXovcHVsbC8z
MTAzCgotLS0KUmVnYXJkcywKTGludXggQmx1ZXRvb3RoCgo=

--===============8851229439593077504==--
