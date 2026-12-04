Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372123;
	b=C718ttDaxUukyYsBUu2Pna9O/04F9lirEG/Ku+tORkTju/l/8JmtPS08jUiBUxvRyWJE
	 NNZcxjRyqgny88Fxl/WEfdFdQWzF9jrjYkKG4yvu+ZwhIGu/St3O4QpWyMnJ+G+VY2AzU
	 p/705FRe9bWJoV6NawbX5/gvA3YT8fBa/rTmizviRb0n53zIw7P5eRYoJ+xqs7KCYS8rM
	 T9Sa8lq6SmALR8BnhinsksWgyhvvEW1Z81efiATb2Utd7Ue3aceULWVJ5ryCVUc0pqWes
	 Wy/N5hj0p4SCLYHmRn6MbKaH8QLKtZasNbpCAOJBCr6zVKEj063cT89r154ESgcr+tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=MFihaq4rwoZ/lzwIXU45M12PEwsb7R42iTPEvMhiCCU=;
	b=JCFmvXALAqfSeg4zczzLSPP/QJLtE/AexCwaC8dCAqp9uC5OsOqImxucPh5CtP095zy/
	 l0+sUeSE7w36ZRXN6ff3olx86WzALJX2AZfe9ktETsowglhHBtXf9K23kbjq1LqmVJQwG
	 cWW5CqNmt5r8SKW0lQBwceSPedxosNkLFkbPj9kv9P3TwREi9HG4x1yzMrq+b0RaZ5uqC
	 3awRfTn2huDXzGRT7gFT1BfNJ/LLaOjjpJLwCMj0AknSz1cbzSQI0wBjB5hyImlbsG+SJ
	 XrSIh3jCzTuoEWWvHL2RFLWF7bROTYngCvpTkzojF6aVGaHKUqBpTMS9tumlTj7CmuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P9eQKyH/";
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17BF9606A322
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 08:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17BF9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P9eQKyH/
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-92106d5371dso8421446d6.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 00:15:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796372122; x=1796976922; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MFihaq4rwoZ/lzwIXU45M12PEwsb7R42iTPEvMhiCCU=;
        b=P9eQKyH/+jlCr/MQpBVxWfg/ZIn5egwOuV9sIZF+95PG3OC8LIYMQRy41pUbZ5zkbT
         oUL3IgSiTObp2aE/zcmrl4DqK2oLgTIExnMWTRXDeH6O6yXGxRlVT161n30oaqU5e89c
         qcFWapBWScrixUJmFkgGgf12yeTc4IV00YbWaTjkkntdsItkgMkNsEaE95jRKmzLbKDD
         +dSqsRio9zTBfBGB6iQZTl+3ftMWl4+Y4AMEYL6uFYVnSewm68TOwqI8JUAyOQwT6uII
         dpjbvTxKV5g7s9FGMvnjn2Ha971/qzSbXX1+rKzyv4T2pT3V+YJlLqfi5WcMyfC2xIn3
         kyTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372122; x=1796976922;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MFihaq4rwoZ/lzwIXU45M12PEwsb7R42iTPEvMhiCCU=;
        b=hSLV5+reUNGFNo+DRNMQP/jYO1zh5Cx0LeLl2v1Z8q/BtUC1DZ2udCmOONAQIIMQ6T
         eBmPZ+doSkt0G5VoVKb2kzPtMI3jMaTvC+CZHKxT/PzYIgNup3X8KYg700Ci1LI7xPMJ
         gbrUCxMfgiTXG9K43CZXFGbKF/SlgzgSP5vUnqtJRsQQwDkIe7NMrhHNTnMoyjxbcAPj
         CouG/X7xlZgG5AGiN9pdApholjL7JpWQQh8I0a09OxhQmPk41P6pm8dKzpNxxbQUBPj2
         OKIQY1D9XZyT27hCZ3XKmMgc1RGIMjdp81xf5Lz00NgVj5VppAhpcL3zmwaAoMto+Zgd
         xC9A==
X-Gm-Message-State: APuU4Z8DUPtYYK8tAn8tyrKRB0b2Q+OW0jAuQV+wnp2vsGydcfLvTEw4
	4lilOaHaFowq/OhdNEDX219rDT9Yzt5IqF1XD8YLsH6Uoh4WfEVpz5Y4kE4fOw==
X-Gm-Gg: AZFdTZcMjlISDJxiNQVSjYFGr7NVyMlVaZsvRaPb7YN7sOP6ozxnFVWv0Ctrh32Br/b
	6XqFfVnCMy3Q3cF8xz7XVNEOD4fW2otZP8Ben8aF1E2mWjnwHaYUXLf1FclYz3JOlDJNmw5kvqZ
	dXEB9IYKhEhzQUndXhMJHJcLIMqpbZb4f29XyyYlPqWW/+W/TN3jUs+VyK7e4ZdoxkB1KOtnoBh
	5Xsb0aVsN3xAodexGMwSy/wkDKxYSeC0b3mayYVsEcwxayUbhfz+pOK20wnlww0rt50VMvE/bDW
	heqDww3JjUMpxApOegXfMj91VuBR2DSADnpLZbuZtCrNcQQHCDR+x9IVh0qD0EFw1XTLBeXNJGn
	3dUQoiQKQccI1l5dsovxQYX9JkMBkuFwwzxwSWaMl6K/ZfZ5r6jqVLQjnyJ+S0LpeK2HMrlTPn4
	ahM/9q6EW2lUwFQmTuNVQ2919Ns1rEizBTuDmAay/rgWos1SrbpFseWxF4mufhyD75FySgmmrBO
	vipmsKlhGhhpSI0lVHcBVV8vY4MFCsSU0NODKx6W3tWIXytexLvSZTWcNQYZw==
X-Received: by 2002:ad4:5c85:0:b0:921:2378:4af0 with SMTP id 6a1803df08f44-921d4e90fe5mr75541456d6.10.1796372122126;
        Fri, 04 Dec 2026 00:15:22 -0800 (PST)
Received: from [172.17.0.2] ([13.92.34.157])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e056455asm17201936d6.9.2026.12.04.00.15.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:15:21 -0800 (PST)
Message-ID: <6b127699.7359ca03.1c034e.fa14@mx.google.com>
Date: Fri, 04 Dec 2026 00:15:21 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7980783720908289445=="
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
To: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com
Subject: RE: [BlueZ,v1] mgmt-tester: Add test for Device Connected with missing remote features
In-Reply-To: <20261203205525.950813-1-luiz.dentz@gmail.com>
References: <20261203205525.950813-1-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7980783720908289445==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1231105/

---Test result---

Test Summary:
CheckPatch                    PASS      0.47 seconds
GitLint                       FAIL      0.31 seconds
BuildEll                      PASS      17.20 seconds
BluezMake                     PASS      251.10 seconds
CheckSmatch                   PASS      255.98 seconds
bluezmakeextell               PASS      81.84 seconds
TestFunctional                PASS      1069.05 seconds
IncrementalBuild              PASS      248.35 seconds
ScanBuild                     WARNING   915.07 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[BlueZ,v1] mgmt-tester: Add test for Device Connected with missing remote features

1: T1 Title exceeds max length (82>80): "[BlueZ,v1] mgmt-tester: Add test for Device Connected with missing remote features"
##############################
Test: ScanBuild - WARNING
Desc: Run Scan Build
Output:
tools/btgatt-server.c:1204:2: warning: Value stored to 'argv' is never read [deadcode.DeadStores]
 1204 |         argv -= optind;
      |         ^       ~~~~~~
1 warning generated.
tools/check-selftest.c:42:3: warning: Value stored to 'ptr' is never read [deadcode.DeadStores]
   42 |                 ptr = fgets(result, sizeof(result), fp);
      |                 ^     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 warning generated.



https://github.com/bluez/bluez/pull/2977

---
Regards,
Linux Bluetooth


--===============7980783720908289445==--
