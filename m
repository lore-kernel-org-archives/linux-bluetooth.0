Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872732;
	b=SgkPMlkraP5Kc4lOJRzW46uB4/MN4KxU1Y7HTyQEHslpQJ5wofnpfyPbVgH2ROjCT2wG
	 seg1BoNB7zM2Ao1R7xA6UkRI/T9qVAgNGHiutKeu78LvKMTE334Gq9Y8Qt6Dnr5gywMqL
	 79sRjej5N2hfy+cGJaPZMeOAvat2CJO4LTrCMpiHP5WoTI5xTlj5bOpJqZiPxJVS12qwL
	 pzlWnmzwbiR1W72B6ypCb9X7ak5Z+4wRgED9mCK3tQpZk7nKaahn2RFyeqJ3Rh91qAlnR
	 G7q2fV+g40GJYqdm7+39xkZ+2t7UKP8JncN7mAomco/TbAWpq8qCfbp5IMIDEMzvprw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=zi6uW3WRVpx2QjIbHJxaqSzSNkX9SYIQaShv0UcCS9E=;
	b=OLz+aUY/NU+zFt+xcog1Z7yA96aT3E9h3LAjr0aDh3thR+f9u3sxvmgdMg9Co4ho145X
	 jrLAKblxKlibgV8BjTeC3sQgrsDMOoFKoC2rdtDWkgjwqN2dnoiu+oG7Z3oEKTgdPA1om
	 Tv+AqcEkuPqvKpxHATryUBDOgF2apOp3m58BMc3F/R7KSIqTfJHWQF4UtgmUoeeQ5nsRt
	 4NaBFotp+EC32+kcS9PwuuRVbVmxm5WGqwGgCeYhHz97bu/DkkR99otrtHvOl6CT01Cqf
	 IWrFDnhgGhOpkOUA3EduirXyUP0LV/AOCEsWtR3RLlCAc5XEX13++kIFKnepE/j3h7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=INOYrOxE;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7666F606A31A
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 17:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7666F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=INOYrOxE
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38431138772so5274611eec.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 09:05:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797872731; x=1798477531; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zi6uW3WRVpx2QjIbHJxaqSzSNkX9SYIQaShv0UcCS9E=;
        b=INOYrOxE5/NlMkIufAQ5yz8D22RQNZCFkIP1cGUspaxsEyQbti7z48gSm1g5pgGeuv
         3cDGeVZv6e4gab9kfFv4M8SB4iOMzv2o/fcmx5KcdXOBIY3B5UkAKBbaxlm7+mArterf
         tjZpU0r4lglIUpsiazq6wULJ3aeXV2Dp6SclTbHypoS3AtbmLAWee/vBGGTBCGx3vpm0
         aMbJiPxzY5MctuQqvullpvK554RACM3tvLZHs4sosWrzlUZAbD6SqVJ8X4/w5faVUFx6
         u5zdqmdPOT1bv4Dzblj5G8CE7u+315DKfK5Ncrf2pe+2uIcp2fqLT1x32FJAqgUOHiK6
         6iFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797872731; x=1798477531;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zi6uW3WRVpx2QjIbHJxaqSzSNkX9SYIQaShv0UcCS9E=;
        b=v4RNwZWy0NaBwDlgaU42Ekef2MKbi1M/tg7w3rTDpjuBZXE3G8FXqkDBmuEppHFIo6
         lnUFq4RKxyGCA3eCAtD2iKHsfm5IRrqK5GOlwdccSan+Q0elp7S92bcXEYZT7ih6yMS3
         RI8M4TPJNewnlzcMyLhgCOkRIx0A5d17uCThb4DCirlqIDSN5mw2cFv2f1hUkTmunjlA
         DnGKlg0Sm+s0epxf2Ugr9w+UxcPXMsH3vjdJ7Ps+7jVgUdQktQI8q2T8JrfPm83nJyCm
         FFpleFo2hwZnEqMC8i07X57mO4wsP4TmvavGLczjtPyQMhdLyYhy0kw3lIWcd+gocIZF
         tzYA==
X-Gm-Message-State: AB4q+uFv9JvK7UmD9nj8JP6niL3xE/Zj9mdBGb3TrwVEld/MPZMg82Aa
	cMjFo3q9apoBd2EvcCEWXDQgrwNBju+g4dl76HFx3gmxVWrlTWVk03ZKiyxdlg==
X-Gm-Gg: AZFdTZfb/I7+kn6Giu6XzwHle+NwGkpbzxm3Lvdc5/W+tiDvPToKmjxSp9XdHxK22tj
	TaLkOuamsFETnLUlF91iIc6RkcoXQPAxxJB0Uz69i7tqnSxq70vfI66cPnxDbjZq1EwV25mw5Yp
	hLamHKRr0C4yqawh0hC+vBjurqcCMo1Lfsf1sX4gb6WJvn5Evs9g56hPM31tBmtgIWM02DW61M2
	5ABjumfDoCqojHOavptbHDR0bm3gP0nW16VM8Zk9Mmr8WoiWDY5GRr609M9usMduTfapklZCFmb
	a0wqsRkvzlQWs1oOyPmGGVEf4JveUAUhO7Fi5P9B0GCt6uEJsMODTNHXxP9t0zNY9AsB5oC88RV
	bD+C++AAc6z+eNmN8VY1Woit1OGiSmpU7fhTDgomcf8SYjOtb9RuDTZTVqRbmBGyKMWTCi9ysat
	LsaacxG5VccTyuNnk5fwdnx/Ld7oDZDFGb04PlU0QPCIfY81FcCUkpdQFSd1+Ac6pYTJGxW6x1j
	dWZGnZ8QwL0/YwOgJlmqSFo0qRoVTbpXwcxJdnNjREZ9zdUmFDQGxe4oAwTKTWVOHk381Xm+hww
	eNdLjbM=
X-Received: by 2002:a05:7300:8193:b0:386:9b9c:ef1b with SMTP id 5a478bee46e88-38a99fee77cmr11525077eec.3.1797872731379;
        Mon, 21 Dec 2026 09:05:31 -0800 (PST)
Received: from [172.17.0.2] ([20.168.103.12])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a2ffc12sm27802927eec.7.2026.12.21.09.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:05:30 -0800 (PST)
Message-ID: <6b295c5a.27461cf4.26e650.19b6@mx.google.com>
Date: Mon, 21 Dec 2026 09:05:30 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0713949839085849033=="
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
To: linux-bluetooth@vger.kernel.org, arc@empyreal.works
Subject: RE: [v2] Bluetooth: MGMT: Fix discovery stuck in STARTING on failed start
In-Reply-To: <20261221-bt-mgmt-start-discovery-v2-9b41e2d0@empyreal.works>
References: <20261221-bt-mgmt-start-discovery-v2-9b41e2d0@empyreal.works>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0713949839085849033==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1250382/

---Test result---

Test Summary:
CheckPatch                    PASS      0.58 seconds
VerifyFixes                   PASS      0.09 seconds
VerifySignedoff               PASS      0.09 seconds
GitLint                       PASS      0.24 seconds
SubjectPrefix                 PASS      0.08 seconds
BuildKernel                   PASS      23.32 seconds
CheckAllWarning               PASS      26.49 seconds
CheckSparse                   PASS      28.87 seconds
BuildKernel32                 PASS      23.38 seconds
CheckKernelLLVM               PASS      25.71 seconds
TestRunnerSetup               PASS      561.30 seconds
TestRunner_mgmt-tester        PASS      84.90 seconds
TestRunner_mesh-tester        PASS      4.13 seconds
IncrementalBuild              PASS      22.12 seconds



https://github.com/bluez/bluetooth-next/pull/1428

---
Regards,
Linux Bluetooth


--===============0713949839085849033==--
