Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749576;
	b=4jffFwRZPKauCKi4Liaz6wrU+5QWcr671vOujOhDSrEjQG9al+j6ZYCL1C61mcTaxp1z
	 7Hz0VIIvSTVwF3GWg6Vw1u8Y0DvEKH5Q5FdW7qWXndq1/4AYgdorB20M7ChgZ6J3xZWmq
	 vq8b5R65WS5MHi4w5JEfuwX016tvOTIfFTfmUK1qJI+uTzF3hfC6O2l8Jpud4+NGUcqml
	 qPsw7GkpL9PQlhjgTPC8BegWEqvhmpM7WHfUvDBIbDEGI5/qckUOuLwDHoZyfwsXNfykP
	 4E3/hZFL40/6EvHBxsCn8dwNTUVohijL8hLgLhj4JOnymlF9UDiMGHxSz3Pd8fqx/xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=+S2auDgJ0WLeSl1NXUsQ2On43qYcPqPZWGBV6TmJKKQ=;
	b=dVsaLhxYmrtHodaH0RB+w+GNgekomPY8n7+XdMQWg6o54AtqGIa4IzP9WEtrossR2VNP
	 JA/jl8Y7X3tKRmU98188QZXYirE4WUQEFLS3UtWczT+LjC6fttQ7C4Mhk5mO3d6ulOEB2
	 5Wm5vQsFmEtvmiXK7GTc2s4aLIOaDzdk5z1TgBjB4eSqVy36tFlXdfr2+asxkcP33TD2I
	 LyjU+tsi2NuIO9D2EU5NKGHwb0eoNnS6JiDHdG5hyT5xnAVylxIPQhFNfFlO6SMbywlhc
	 bND/cT2fFn3cNYL8/7Bw4chjmqtz3u6HDt8QqkAf/PTw0jbyoQWvTxATK8M1CTOxHpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mYkauS0M;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB42606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 17:06:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBB42606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mYkauS0M
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94961ed97bcso7878885a.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 09:06:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749575; x=1797354375; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+S2auDgJ0WLeSl1NXUsQ2On43qYcPqPZWGBV6TmJKKQ=;
        b=mYkauS0Mwb31XghA/8VWU4EoK6dZltY/l/niYbnTCJoYxAB+C4l1u1xpFHXnZYbnIZ
         Iqf0n4vPvTcaknynbDb1TgpN+xYMeATlK4NOGJnEkYqtt4AnQA97rrrPtV+jMwfda9ac
         aJeZYUzBrNbenO/YvQDWo/e2B5vZYUPLgeacMh7nXfQb4Z5jqBUZcylD7pg0v+FDuQy+
         RGAN/q40TDW+Oq/cMxoHtJsjtIHOgukePzENJeU0YC4BZeWjC6/g9EJendwvNC868qTm
         kwP1hy6eAw2yV2FMFsikTFHPGiNvsfjNcwK3eRe/r1gJ0ODv8FIeuuKQ6gQZM4zFHE1n
         IKJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749575; x=1797354375;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+S2auDgJ0WLeSl1NXUsQ2On43qYcPqPZWGBV6TmJKKQ=;
        b=0R7u6ANTLGk035rLqsC4Bff42LXcXEb9YnAbsj9D09ySYbphb5SIOm7uHfMoc8XrEM
         D4Luqwo3AopvqewKDo/tQLaQh/fCJj8+N+JeJe8IJZSzfsQXTVYjqd1ZJ7dEhKhcrkeM
         G8XJ+G19ehGd0VpvBc8RMAokHnjhrVyvzh2dtBJMkpKridKCKGxQRa4LthjDulJuDIJp
         fElH8RFuIlWVZt2Bp0HzenAFcpf5mvYBtg2SpBYx679fQoQLDRY/oCix+iA80MEQk8R0
         9tTuXr2y0PFcBjX5POdsUHlQlNWAEcntizAceTI1h1u3+/fIVExmX3IITgiJdk5FQBEk
         CPvw==
X-Gm-Message-State: APuU4Z/Wf8uvypouGK1WqDV5pxRnNCIUldmqZtLTIzRXnOu7g9TBzPFd
	lVMx9niMb+hsBlO/GhFMMrMY6s43B2r2k65fQzN3mtVCKvcVHDCgBwzMXlm+rw==
X-Gm-Gg: AZFdTZci0w35cB7HTAycmI+tZVLwzCgQsQ5L5q2SmYvJWUXAjOjLqDcrLqSBCDCCvhg
	Y31GvZCvQYqNYgDqizYf8P1/q7kYlqkVItAcpwnQ0j3vV60mPVSK0Mc/Dz3DQuQuLDc5o4H07R9
	abRJfjetepAKRkIm38aikFtg25RUuRdK2b6wOusk+sJvJpML8L04+NnNsudJS7y0lLeLP6JcbBe
	7xW7RaYg/Sw3ylp8cqJd9612wVvbq+B364AarIrdB4KosZ2g4Eh5+HJxK/Oqn6Qo+2QDFmCEsAg
	vhH2YmZ63vWKCPcZgAibOn8uwdjoMwu/2aecrCKBEzRKcHRecNkxBTBVPYA7sOjYPOjEbUahg15
	K73zIfdHQIhg0zyxnf2JmJI49T22MDEQviB08DsMo0pSUqCDubSUFzi5fdkclG+It7/3Ghs1xAF
	QvE0hqvkdddTAYbJeDY8O9daEm/M9wZGlB3W5YF7APJPb4Ej2f+2gq8ODYk4ycMyh7c7r1MtP0o
	NGNBzbv3NxdwhQGizGQlkxpBaMSTacLRop422kQpqJAKYtpnbz+lBZsNVHTUH0=
X-Received: by 2002:a05:620a:4087:b0:947:b201:fadb with SMTP id af79cd13be357-94ac2d2862dmr36256685a.29.1796749573309;
        Tue, 08 Dec 2026 09:06:13 -0800 (PST)
Received: from [172.17.0.2] ([4.227.174.180])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f5180a5sm1214990085a.38.2026.12.08.09.06.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:06:12 -0800 (PST)
Message-ID: <6b183904.f66c346f.44e1f.73e6@mx.google.com>
Date: Tue, 08 Dec 2026 09:06:12 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2768666685727226991=="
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
To: linux-bluetooth@vger.kernel.org, hildawu@realtek.com
Subject: RE: Bluetooth: btrtl: Add firmware format v3 support and RTL8922D
In-Reply-To: <20261208103451.2650992-2-hildawu@realtek.com>
References: <20261208103451.2650992-2-hildawu@realtek.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2768666685727226991==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1235513/

---Test result---

Test Summary:
CheckPatch                    FAIL      3.42 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.13 seconds
GitLint                       PASS      0.67 seconds
SubjectPrefix                 PASS      0.24 seconds
BuildKernel                   PASS      32.46 seconds
CheckAllWarning               PASS      35.81 seconds
CheckSparse                   PASS      38.46 seconds
BuildKernel32                 PASS      31.95 seconds
CheckKernelLLVM               PASS      33.26 seconds
TestRunnerSetup               PASS      756.23 seconds
IncrementalBuild              PASS      32.77 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[v12,1/2] Bluetooth: btrtl: Add firmware format v3 support
WARNING: added, moved or deleted file(s), does MAINTAINERS need updating?
#323: 
 drivers/bluetooth/{btrtl.c => btrtl_main.c} | 202 +++--

total: 0 errors, 1 warnings, 1411 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15066229.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.




https://github.com/bluez/bluetooth-next/pull/1314

---
Regards,
Linux Bluetooth


--===============2768666685727226991==--
