Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481750;
	b=V7E9FbzP1N7U3T/z3W6pcx+lpu/GqJ0LqnucpDVXi39XdJJU9Hr4RIa2UXfPXzO4PSox
	 M3HQfSvt0TRWkajAJC1n9NARc2EsbebARPHt2eJ5K0Ls6VLIORJCQ16xKu8MPD8sfp8uA
	 pKIupF5hLoRFDaoGlhYY4Tptb+qjnafI6VLljxcKylVdWSOuHlfdmtDC5wVoeLVbHojuo
	 rIIf8jIfskh5L5SdtatcDXrrbWoqbSpx0IXJeTdLb41DAoIVkPiWBNqC8L0hzZ+Q2N92g
	 Ai82pX5st3wYQU0uFSBXuKP18WA6JHOQ2Lmn9yvxUMdxVVD4PEN/q06ZXAiWAMT/jFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=WIMXIJd2eDXfyAcZ9qKhkEg0g9FQ/1SZJoJX/WFN60I=;
	b=HEF7937dlpd5En2eSwAxdXufkqq8GVXNBRn+1A50jipVutn2wcLnkdBAGrgenEika+lZ
	 LnGNo944gjdQf9xLh/ut4Leofcq+vyeD0q5DquGxt+9pVgmrbyx/mL90bBKKIF2aAnIUt
	 mbhtZreRX8UgFIYahhXO33zwHHMIuwEhDgGE1a/l3dFANDbyBihhrfNYs+16rYVJYAtyt
	 LSd6gKvBBZPAAi6FhkGzchVXL0wBwjM+sLn9SHtyppxYxGq7XtZgKpZJ2N0jrIW8OMjqt
	 dFtMW9YZ+pmVDkvbX0jfOVa1+sJY7UEFeZs1qN4XLTHlmk6VyNfhHyHEQUKJQO9tOFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MN07axhX;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6992606A322
	for <linux-bluetooth@vger.kernel.org>; Sat,  5 Dec 2026 14:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6992606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MN07axhX
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-499f20c7054so974411fac.0
        for <linux-bluetooth@vger.kernel.org>; Sat, 05 Dec 2026 06:42:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796481749; x=1797086549; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WIMXIJd2eDXfyAcZ9qKhkEg0g9FQ/1SZJoJX/WFN60I=;
        b=MN07axhXPj48PnGLuGc/0YxjGVSfmHC1b3fb43GOQqeo9a9vO2wQDc/utWVINbU1sW
         vIr4SFhSLAbSBtS7Rf++2UNPUS+MvUOAAwrYehgbE9yAWJZlZe3LRTtC9zQiOVF028bv
         0gg3TtiMqOBNtSniInaiUDhGjwaazDSWQRHNqQWFQM9he8zaa6ksCReFV+gNZ3aDaMXw
         YPHI0EZpOjB0Egm7DMLNfYao94GgLrsDVitvPAYy/WTvf3yYY/A6LmqJi3gA0BEOrAzz
         7fhR+D7tZ+0Lh6MBvdXu4TSBtxUyYoiWUp/lS3UlDjNcIdP1OEylFp63jI3iIo+aFibN
         nhgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796481749; x=1797086549;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WIMXIJd2eDXfyAcZ9qKhkEg0g9FQ/1SZJoJX/WFN60I=;
        b=L03zLtKK40vvs7LWxSTIRZSih413yEu9lzWMKheifjCMyZdJNwPb/Ce/XbRDegECtQ
         B+7QOTFZdg5tF56L2NQ7IARvGjuqza2hspCtWwbSW7nJEzg83o4HDbhRcmk/wSiNTwd3
         cNFQIDJXQzW1HL9Xei5nBfEzf8ZDQnEAPkC0bcJVg54GnRsg9bn0po9uMHL5/qIEXoxO
         ULisImZ3fQCu3K4WtCFbCP1NwKLvczuEJ2yAIbLzqn9xnthA67JNXx9fLPjvq0+CN3eZ
         qoXfZCyV1L4mIzt3M3s+g7gKiC8n3cmYysZsljjlGt3qq6/5PuiZjDA/oXEOSBYrnlpN
         FuNw==
X-Gm-Message-State: APuU4Z8egbrNjv2WhIlZCDgm+0N15BDrjXh893BllRVePItomZ2Zz9pC
	DqPbs3rg0K/rnz9zGYqBixCijfCnkGeirQPjIyax4qzWy6S2HKgDOO9rXfeQ6g==
X-Gm-Gg: AZFdTZfY7/EVtfTBxKBnfiq2ehXd/2u6jMLJU5xt+pa0nLW5BfuC+5airBu2ikTI97d
	yy8sN1q+9rp67aTGIyt9u7u5d+Dd4H8HtvFI7xhUHJj4eL394EUqA1QYf+6tDa+Erm3zcIOo2m6
	B9tRys6XIm53z4OWJ+OSNHwXACXF3MMkuWZE3SoRgcB+CS4B4my0iOWXVEFN8wok4l2zFa3rqvG
	lXgOSiTRWw/BlpVzO6qgk5ucjoh/wLLDtV/7+kKmqmsJwJ9n6UoGxVybE+2cnj3VdrtzfZcDmyJ
	nGodMLT38ygkibkUpu9/O7Qpgh3Wf6Ruchm4yfJC8O6Ej59Ff5fDBcdGGJ2+/WqudGC06InKg/M
	2683AnXxeAb2q41nNR5txAShhB8y4RnmL73BZd575KG8imV4GTq/B4FDgmG1wA/Jn9RrdPnYMVX
	1PxuMuPjo65iw3cq4S+kqMp/Ns+sAXi4h25qcMbr3H2Ib0bD/y3eDg6Lu9PycdqbSoDFEvJd8gy
	yDtNxhZcdSnszsSkqHgrUd9gYC8udhCnP4Hy/nsoOfp5LrJb5U3tlExB9xYTcME
X-Received: by 2002:a05:6808:2507:b0:4b9:a829:f015 with SMTP id 5614622812f47-57f207e19damr5307658b6e.33.1796481748642;
        Sat, 05 Dec 2026 06:42:28 -0800 (PST)
Received: from [172.17.0.2] ([52.173.237.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6a74e8sm3344313b6e.7.2026.12.05.06.42.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:42:28 -0800 (PST)
Message-ID: <6b1422d4.29ad0bcc.69abf.e064@mx.google.com>
Date: Sat, 05 Dec 2026 06:42:28 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5377973719824105594=="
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
To: linux-bluetooth@vger.kernel.org, clintonlee.taylor@gmail.com
Subject: RE: [BlueZ,v2] device: Don't rewrite unchanged cache on removal
In-Reply-To: <20261205062926.65953-1-clinton.lee.taylor@gmail.com>
References: <20261205062926.65953-1-clinton.lee.taylor@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5377973719824105594==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1232686/

---Test result---

Test Summary:
CheckPatch                    PASS      0.44 seconds
GitLint                       PASS      0.28 seconds
BuildEll                      PASS      20.93 seconds
BluezMake                     PASS      312.62 seconds
CheckSmatch                   PASS      321.69 seconds
bluezmakeextell               PASS      101.40 seconds
TestFunctional                FAIL      1276.80 seconds
IncrementalBuild              PASS      318.04 seconds
ScanBuild                     PASS      1219.34 seconds

Details
##############################
Test: TestFunctional - FAIL
Desc: Run test-functional
Output:
FAIL functional.test_bap::test_bass_past_earbuds_transport_acquire[hosts11-vm3]: AssertionError: Failed to acquire: org.bluez.Error.Failed


https://github.com/bluez/bluez/pull/2986

---
Regards,
Linux Bluetooth


--===============5377973719824105594==--
