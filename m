Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688543;
	b=SQHNOEUCG8Ia5wYvpEQHjJXR1VGm6XhUoG2j8lLC5OM7KlCJgqR/LeMR+K0qABPTqoGL
	 o5pe7uUAIMw/2HyEQ2clm0PD6G7k85v8U+N1DYceopyYWtgHuFDXuvMLpKVt3BEsYtcsv
	 ft15EDeK2LeOPZMzJPKPnX0dm2rxQkwA1o8/dMmrOqQxL+U/LglnzVKSNzMyq896YNOJ0
	 HAmRzfyMHuo5L07HIxzTpQXN18mCIuOXwMv42/00z2yhcUiRiMie6cdONjLP8ATk8iVSj
	 jCS2Ws8jJ3DRQzIqNFiL1De8iXsClRr3GBmYlkl6/UvcfdXTkiqh+vDEHSaGbcevsxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=eonxSvtURtzoKXS7VkkGwfAWVgPT0ccB8ceUdqjiU2s=;
	b=BSpRALa5kq3PD6DQmk/W06rpNoZkJeEw+RSPnt8zB+AXVKEAuj2K2viAkj1kjkPBO5R6
	 JvcwitacNPRgIJnuliddsWapY+uz6xgii/zs4kYCsn6kE2ZsASh3yRWp3m+xx1fseGYZp
	 aAlepzrvRhRJa6ZNhfHqmU795bUSa3Iud1V8sIVYjcd8SKBSonitdBJbBOlWy/QZHHuio
	 9yCMvvaQ3U1DBe8o0bw83AQV2sMP2rA0liycrtc9DVBNOZDwdBavUql8T0wf/IyFY90hy
	 yqOP8vR0W1yaH1YOvcEv1YwPrb9kG+qCg8czjgBLwqDl/l2+MXHKjRWs4jJMLvE496w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qbTgr0vD;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9987C606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 00:09:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9987C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qbTgr0vD
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-4932b13c4ccso2164940fac.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 16:09:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796688541; x=1797293341; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eonxSvtURtzoKXS7VkkGwfAWVgPT0ccB8ceUdqjiU2s=;
        b=qbTgr0vDPnLH2OneuZUBMOpwniQvRcEehUTZ+gAhRxmiWcA2x9EOfnrrXZI2jpCBWi
         0WxYE9+3Zir0ThiWPMucWJskBLrum9d2nzjv9X5H/8SWfZUVdt9ogzfSJQgXKLG1sTlN
         5LSSz9gx56PbL0pJrC4A5PTcdzhWsCuT2mT7JshzomoYgSn8195l7nWkKFrSmAxqbVTH
         byPjKQPGbFHgEjLqtopLHdGsn8Mje3EwFF2CsgfBDLIiSa/DO53S7EsVqZvFXwSG+61U
         Js/D+CSxkIJbNYI5MKIA1hbpSID4WDGaW3BJbR+5LWPzDSX9WTUNJY6FmsV5NGtNf6Pz
         oxGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796688541; x=1797293341;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eonxSvtURtzoKXS7VkkGwfAWVgPT0ccB8ceUdqjiU2s=;
        b=gREEGPH3RlRyijngX2YCeSmLWWbTBYV3Nu3djL7v7ECbpW+Xm9CLbSYv8DwazVUPfl
         4NwjQKYADtA6yivVRvIwf+x3xduApvBAhqBlbd9C2MleD2RkyDaZDOJXKNSPM7BF/K6Q
         oqkUhTZft+QUIkZbW+leRBZlw8trAebziljO5RO4XQS/SqB0YSZczeVk9vy2mGVn9cSj
         TVU9fQmImUwEfkS4HXQw9K6t3wglPwGibcJ21QF2Rpbto3F4dc7VlVdleBr3mTqX4z4U
         MhkCEBlBIGyKRdTQV9mlfOQJjeUiB7TAZ7PR39vgIvu3wc7rqy8d/Haoi0GyUqXUDs69
         hQ1A==
X-Gm-Message-State: AB4q+uFmSMtkNXPU3DdIpCT+ad8ZC3pLLKIFKRn3fVu/dlGmhrvD/1va
	Jmj2Smgbz/S9XcMywTB3NdUyyOO7LjsuC1QoTt/zHq9yWM7OJ2nbotFZKhU2QA==
X-Gm-Gg: AZFdTZfShMwoUlwOqv7eXz5yUndUKSPbtXLy1H9FBjGmF4AOYnTBpOCZuGcU3u+0tQ7
	0p8hkkXVOnkvBvdGL5F6X0zIRLo6AgYTgtXzpmQEYvkqT8f0/i5lcJJyn0G0/e6ia7cwJhPYa1J
	HrmVdBl1O6PlXFHy5GIyjutXg0k1ifbyaYqBeuz0b/P6eXqKr7qWMTrJ1LDN8E1b57Yw+IhMzNp
	EcZYWIJFgR2alTUUHyOOuUTdZqWklzQrnJgbzeFlX0Qn8BLzBLfNRwpy68wCxSMKSD134+za6Y7
	uSZWH5RKKSLPQdtQVR8Pky/vR/4weJJml15FC4FAKL7hsA07mDdlffQAT9TjAZFn2Cv9ui1rYNZ
	K4JGXSkUQKIl7zlWDDeT0RtEuITf5wqNrKJEuVrFDxmOICEWTtOapQwneRpEbVt/3k3SmdGSEn8
	D58b1mU0MJICTaDxhegtTB/OQ2EsvmbE1onHgdniv8WM+eMQg8P9Atjg+qxyaYGyN9Xwn5PKDdS
	ndmRtNo+8KytoitzycDFacFofRxUZxaPdZpTNlzXEgjwNDGSd02odUTltUQ0g==
X-Received: by 2002:a05:6870:3d87:b0:4c5:9caa:8286 with SMTP id 586e51a60fabf-4e3d7bc4325mr9317972fac.48.1796688541281;
        Mon, 07 Dec 2026 16:09:01 -0800 (PST)
Received: from [172.17.0.2] ([20.80.87.252])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3a6e3d5easm8395180fac.1.2026.12.07.16.09.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:09:00 -0800 (PST)
Message-ID: <6b174a9c.a8122b97.29c286.5871@mx.google.com>
Date: Mon, 07 Dec 2026 16:09:00 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7728121638058755682=="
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
To: linux-bluetooth@vger.kernel.org, frederic.danis@collabora.com
Subject: RE: monitor: Add an OBEX protocol decoder to btmon
In-Reply-To: <20261207162326.1412997-2-frederic.danis@collabora.com>
References: <20261207162326.1412997-2-frederic.danis@collabora.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7728121638058755682==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1234658/

---Test result---

Test Summary:
CheckPatch                    PASS      3.77 seconds
GitLint                       PASS      1.80 seconds
BuildEll                      PASS      14.41 seconds
BluezMake                     PASS      198.45 seconds
MakeCheck                     PASS      13.26 seconds
MakeDistcheck                 PASS      109.12 seconds
CheckValgrind                 PASS      256.02 seconds
CheckSmatch                   WARNING   197.71 seconds
bluezmakeextell               PASS      62.90 seconds
TestFunctional                PASS      899.06 seconds
IncrementalBuild              PASS      245.53 seconds
ScanBuild                     PASS      654.43 seconds

Details
##############################
Test: CheckSmatch - WARNING
Desc: Run smatch tool with source
Output:
monitor/packet.c:2293:26: warning: Variable length array is used.monitor/packet.c: note: in included file:monitor/bt.h:4220:52: warning: array of flexible structuresmonitor/bt.h:4208:40: warning: array of flexible structuresmonitor/packet.c:2293:26: warning: Variable length array is used.monitor/packet.c: note: in included file:monitor/bt.h:4220:52: warning: array of flexible structuresmonitor/bt.h:4208:40: warning: array of flexible structures


https://github.com/bluez/bluez/pull/2991

---
Regards,
Linux Bluetooth


--===============7728121638058755682==--
