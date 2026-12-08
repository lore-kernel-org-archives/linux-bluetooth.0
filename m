Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749309;
	b=HAHXK8NpBSkgnsorjdwO+BLI9MnWsswC5nVVBkEesA0kV9cbefJ0jzDPzCcLqH2iU/De
	 fssW8WFect9DcIfyvKbOy+DybBB4/s/IFbo30GlfKWTTYoxtteUvmYueYgGaIixmBYUe3
	 uaHwt4Tf4QjZ5mDzbN5ZtOL3cBirsKkkbDKSbpdDMYdz1u5J4bzGXMRb9cFLBgBUHiofA
	 Au9uHb1ynT2fw3oVF9tAfpGNWd+7cKvmOuryAHXmfeWkh1RIg5dIOKXNyQL3r7MsJ42Ps
	 jKV2LS4gb/Y/Iznxtsevui2z/2268Hurppqia2kSMwAliwn66fjZdEXX2P60MkyEv0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=/1PoiWIE6IsCOx8kzFEj816oPPdnq/plOTuCKihvAGw=;
	b=D6F1vvzzP7SHKwGzKK6v0rugFWYtqrd89ks+nMAyCELCggRONOOzMQqyn+VIQsS4auWO
	 m7cuEWaGbv0+y43nfnHGXGonptOYazgP15a1pf9YsquvTn0gPSuGr6gG7TjrwbTyyKx+c
	 247n1zpk5T38o6TAJAe+fdrLFpg+4gG8CZDou7G8wGnmYUye2ms9PqIU1N7ScN7xMAPmy
	 LWV/0k19YRuAnt6yY/SBnPaz+AdC3nAci6pIcUp1JmgkrKoTeyfOnWU6sfEdeZs+1W7IJ
	 3XPGEsWwbLGdZkCUtj0XyRDCQLK1xbzqldQvfLe6D4TXIiwvslRwZ+7Xw8cznZje2FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G9Keh+TA;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC75606A338
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 17:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DC75606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G9Keh+TA
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so6878a91.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 09:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749309; x=1797354109; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/1PoiWIE6IsCOx8kzFEj816oPPdnq/plOTuCKihvAGw=;
        b=G9Keh+TArhIbiihHI/BkJY7UxTwBer55fGETC2xprh5PNkwkXT/TywpA0ihEdj7DDV
         bUn4OvTsRTZM2lg83TgLNUW5aXqSQx5ENkHretenruO+GxoyhOLlTj+Y8MCuqfrmuUFi
         QOA+I9lDYuEytnnOY0wMNrl7Y/zKusWiI213kLPVHZHYiV/ra2gD2ryRdowINrXTSC8h
         X2vGxzkHO7lEn+qRzw2GU/jl5zVLY8qoncTbb321qw/LrG8Zn1YpdQn4h6m10PLK+Tlv
         BdAcWuyLLh+Fd1QXeUjFj1ClRzg6gA9gu7qYB+hOnFnd14hm7NuWsdBe3a99Ix3BH89p
         5XWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749309; x=1797354109;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/1PoiWIE6IsCOx8kzFEj816oPPdnq/plOTuCKihvAGw=;
        b=2kCEEnoIwD4A5KgYLS97bn3MB0BcfcnxLrTGhlmg8d0Af4yG8PyBrvC02DOnwqh79o
         /RRHPLrU03GgzHumS6qjHKkpmV7vhjv77+ApL7KfKfKOQ5NECUQ7dgIJeXs3nTKMPXfg
         JC4wWUMHyUzxkAb1I1k9Qoonldyhxq5GtOln/6bCalrCuXpoLB0pt7nfGabjwKLkVkFr
         MSSX4E8ZPM8q2dtIjDXr2XVJqOJb+8L0rVqFdU904sJ5W3pPHdAlXYOImjdtJ5dfJmmg
         ne0W2/9y11Vms1k+cwUIsnzv1NIVH1PEsOAKu64Mnu7XHQO2E8zMsy8Hjj4GrK3VNDtK
         94qQ==
X-Gm-Message-State: AB4q+uE0o4JPqrXMn4c2JyFWn3zZ2lHaaaplh9q9WhAZfcVkEtrLL75x
	6cytgw+/HjZnI7IUB28GogW4L/Llf9N+OVk8Smufv/v1tCIOde+LzpnWJGVMTQ==
X-Gm-Gg: AZFdTZcRnNxW+XzEou8FdHRd38/risKF+RG4XdHeQ2+eew7crrBRRRjQ7dmh7HQ4SX6
	fO9JI+K7v+UoP17kM1ybHmssn1uj/AHOcYTLxGJgTSBVHiztuWERVSl9wea419onSgT5qhYcXEp
	NZDYk7Wib9CaYUzi/3wQQVLy/hnj1Gfu/Gr0cHbwMt/295vMXTfHQR2Vf4B6FnBNpri5ko71cPk
	Le0kUyxpvWABl4mxsrq0NcIz5KRN7/FLKIuR5qVcV1B68VJTdQOEzQZwhfnVgF3I6GVNnOzvjID
	Rh0/nHczF2cltq1O4KRzBfdrvalcl39L6OhqtceBEqgm0I7EP4rSHpbonv7sT6+XJ0Xr+KTwTwn
	I3oEUHK8LmbSc79Y/8ZnXYFlBaB/X/x9wnAW4sp/ldAQZ7kz4/wMYzr6j2sho0rowUNm66TOB5C
	Sb/AqpJsExE6aJqge1VbA0IO63/YILF5qXBPu1dDCafpzQlLrIrlCuS9hnT0BWLSLfjMJ++AMmx
	lqDqpSJLtkxqGnU8aDfWJrta99A/j95cP2P4Sk4BIvafjtBY2li+tT/3mbIaQ==
X-Received: by 2002:a17:90a:51c2:b0:3b3:b915:2c03 with SMTP id 98e67ed59e1d1-3b86f6f7db8mr83399a91.31.1796749308686;
        Tue, 08 Dec 2026 09:01:48 -0800 (PST)
Received: from [172.17.0.2] ([20.120.253.2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd1d254sm5279280a91.5.2026.12.08.09.01.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:01:48 -0800 (PST)
Message-ID: <6b1837fc.408d4ce3.32267c.10b3@mx.google.com>
Date: Tue, 08 Dec 2026 09:01:48 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1749093513382876940=="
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
To: linux-bluetooth@vger.kernel.org, enderaoelyther@gmail.com
Subject: RE: Bluetooth: L2CAP: keep queued frame and ERTM state consistent
In-Reply-To: <20261208063141.40033-2-enderaoelyther@gmail.com>
References: <20261208063141.40033-2-enderaoelyther@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1749093513382876940==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1235328/

---Test result---

Test Summary:
CheckPatch                    PASS      1.37 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       PASS      0.53 seconds
SubjectPrefix                 PASS      0.15 seconds
BuildKernel                   PASS      22.90 seconds
CheckAllWarning               PASS      26.12 seconds
CheckSparse                   PASS      28.64 seconds
BuildKernel32                 PASS      23.11 seconds
CheckKernelLLVM               PASS      23.92 seconds
TestRunnerSetup               PASS      549.63 seconds
TestRunner_l2cap-tester       PASS      15.29 seconds
IncrementalBuild              PASS      27.71 seconds



https://github.com/bluez/bluetooth-next/pull/1309

---
Regards,
Linux Bluetooth


--===============1749093513382876940==--
