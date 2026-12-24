Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798081432;
	b=w1tzhMj5k1+jR6lP1PL70JCS4nzkchxSBncr7b1N54k4FIc9FREGSVxOfRaPTQ7nQjcw
	 xer7oa1VRVy2gfewxKaWWDA0bzwbYCKl9WvTfNBV0rKQ8OiYMULMiUwJw4Vvi9xhNGaS6
	 3aty0ZqNUI6Md5/QLhc1wYt+AvLtAlSRmmKkLUAn79SYVN26KJcUV7vnl1z2tj1AWMUx5
	 tRd6zo8mLb9CrzCeBCEOfKtuTL3rk5TzEkB5OhKH7doO/Wy0NjCLql+kjx2icX952C/I1
	 d9YDfsDVbYuwf6JbRYQrNRUmyquhA9FVeZBopL0JQ8HVL5lSvfFVskFUG04mUFTjfmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798081432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=7X4SXN2CVQCyXe/eQoZpR0j5PNqTfca6hVKl04NyhPc=;
	b=Pt67yxPtEeOzeef2QLpT2bNgAzGljcjrZLQvdDg8ixGtP0mkiBfHRp/aN4BTjDzmSX38
	 E2PgwEGNNKHExLRuoGtoVtY+axneWI0bEnok+3Yd1+bAi/6ti7PPaH7aLLfjkrG5RMqSd
	 5WCc7DkMW23nJkg90aUsOn92744RXvxhwOFYWgruIMxq7HIasAryJspH10ZohlAGkEzYu
	 Dj3H9yfe5oeqYjnf+f1DuMpAU4h8tpwLVfnP7uifH51D3xUkv/TaBIdohb13gWsExkluW
	 3cDOqFjlYx5fEM7U2t625nKn5od3V0qHn484Y1jrAggZB1sLy319kmPCH9QkYDQOQhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HwF+zPDT;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B25606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 03:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66B25606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HwF+zPDT
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-95270c9b52eso242795285a.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 19:03:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798081431; x=1798686231; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7X4SXN2CVQCyXe/eQoZpR0j5PNqTfca6hVKl04NyhPc=;
        b=HwF+zPDTVrGJHRpsCLl6pFLxgUyU2ycrb9Hfj4qyLzAA8QtE1z5MLdes94Ee9S95ty
         TsF566YkbJHkJACwy/wvQJgAcLwgHQ62hDbQuRTLuFiBzqQkUyc226eP50dGE9YnMWXS
         Ei6ghbPrq9P9FVJMCR0pgwiYY07JWbOr3m+e2rSKBYaOjbX5+wthr1fM+XYgMi7q32E2
         g1sc3tos8Z5UFAyDDJRRSDPKefeRzhCMYddomq/ERgw2nu7vBOXIllEvkfXk2c3cDork
         9kGITwpusjTuSF10bcwar7Jb4tU3TxpqZluOTA/3wbldMtVp2fuMBfSkfnNO2+El/EAk
         FCPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798081431; x=1798686231;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7X4SXN2CVQCyXe/eQoZpR0j5PNqTfca6hVKl04NyhPc=;
        b=sRMc5Q9uzXYRym4MnEoOJr69JU/wWBQ2tIfQUYfqWAu2tDBoFQ7BogaMz9Dc+fHBLI
         zFymXCkyO8xGg10ciBd/k7zld6S0R/h35/ARSWMep3Qk3usGCpyxrMpwpf/++8wVg9Dt
         907wdDl5eJnc3TpewgP3V7X2pnpcF5RPS77V20tqMwiLOBzrHO7ah9M5vHmpAyWs0Nyw
         P4RrDRvH+zxo+H6I5/HZ/LSpV18MQGBAV9Q1CvJFLYa269lQVi4YjxOTFYKxpsC3WCJ5
         0F5eXhmCEtVzcDsZRgqeKIRnopmOjmz+3OQ/95TcIHxRCOISbnFytJy/6t1yRNfYP81f
         llJw==
X-Gm-Message-State: AB4q+uECCUma7KFwEW0BUgiw7cQrbBQ+jQkgYp/1khOvh6na1BAyJBg/
	UZzrlxrohZFmwNFpEiV+Okx7ynFGOEysoXlvsqVaGrlqluwyMwk0KGr+QKQ4Jh9S
X-Gm-Gg: AZFdTZeMmQWPjQpQWsfSKJUJsEOtu+l1Xp+RAaX+rDWy1PYtYi/uTMIug+qcJtjdLJc
	zXhc9DQQddKvXzGvn9deKn75jqe/Mx0t0Iv7epmyH9kPa58Op29nP8Sg8dhc60bv919PLCttUvd
	Z8XCvpqBOwF/SGAxq1eZzT0PUI95V3Ma2kfuVz0Fyj2ijoLPLseO4kHFCG/UZTwj4zBJ59GrYN7
	Yptir7Ei/UiCx4hrA9JZXxjHA2UiRyK1KbXvrHjzJRlaAcGEkrfhuvgef58p3UohAYTQgFlfGwH
	G0+9dS5D9NZNmqv+S9bRJ3rfz0JbH4jL4q5xRPcNLN2FaUetk1brfaK6w13GqMGAUHStOEThwOz
	jmFUH9nkJXoaEVssWCjXESOdV2uEXzC57oew0h29sxm0rHlpc4FmLAR76uzeU/9ybtYtakgWPcG
	xFc+/bTa77spUkMNx/21VJUaYum/SKE/b+/YV8AJe25QtFB0nQ2IUvNmANwfbGRk+gVsPVoXhgS
	VM+c2rHM/q3pB2vrdfdQ4l+ooReHyF5BFnT85AtsBkBoK9OW/ljseOerGapb8DOltd9EJcTEAt/
	um/W2Do=
X-Received: by 2002:a05:620a:8f82:b0:956:35aa:e24e with SMTP id af79cd13be357-95635aae27bmr919564085a.17.1798081431320;
        Wed, 23 Dec 2026 19:03:51 -0800 (PST)
Received: from [172.17.0.2] ([4.227.171.61])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95246e95293sm1173323085a.12.2026.12.23.19.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:03:50 -0800 (PST)
Message-ID: <6b2c8b96.6451e946.a035d.b000@mx.google.com>
Date: Wed, 23 Dec 2026 19:03:50 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0935633120188190428=="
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
To: linux-bluetooth@vger.kernel.org, tristmd@gmail.com
Subject: RE: device: Fix auth_retry timeout not being removed on device removal
In-Reply-To: <20261223224323.974346-1-tristan@talencesecurity.com>
References: <20261223224323.974346-1-tristan@talencesecurity.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0935633120188190428==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1252628/

---Test result---

Test Summary:
CheckPatch                    PASS      0.50 seconds
GitLint                       PASS      0.34 seconds
BuildEll                      PASS      20.47 seconds
BluezMake                     PASS      315.34 seconds
CheckSmatch                   PASS      327.36 seconds
bluezmakeextell               PASS      103.17 seconds
TestFunctional                PASS      1855.10 seconds
IncrementalBuild              PASS      320.76 seconds
ScanBuild                     PASS      1234.04 seconds



https://github.com/bluez/bluez/pull/3095

---
Regards,
Linux Bluetooth


--===============0935633120188190428==--
