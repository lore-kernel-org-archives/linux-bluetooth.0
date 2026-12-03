Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796260641;
	b=jqEfi3gvJCz3gvXq9nohoYFw+EPlBt3s2OMGAgwxvyPTV2QmR17a2cfDhJhxyxCVEMev
	 ykBQ4qRinltEPwkwuwudV4SQ/A5HcLi/hQ+H2QBJEmdDhe6IykbDb+phgSGXWjTdQ+PFI
	 quS3tHdZfQbrFE7eopVpuWBrRi1DOGfBGh+2KX8uwLO9RDMy9HVcdj1zWUcZmxfDE6sBF
	 9AbwPwsHZPsV+WKRPT1DBJ8xq6H82TlTHUKAQq/RnUFxjkIGzVZxEcCZvsAXfWft/hZCG
	 q7ojCvXI+FhZYNbW41vtgqzK+K5IvjWRj7TB81wGg6QMtxNpjnYG4dopEg+9J1DsVLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796260641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=8ug3FWwG7pRxXWBElbwPBqkc9KsfhcOzAJ2z/QtfYww=;
	b=0OxI5YZL+ORghhpIicGdss/Wx23fmd4rQtKMamRrMq1VJxp5uSbTDbH8B9x/DKYnFeTQ
	 Kw0eYjN4p3+qQun/NkiyxT521r5ZGn6+0veTR04C5wHJd2l2hYj19hnw6Nak838ukFWaE
	 PLE2JZFZHSTgRFmV8oChegEW8Bnufj/LV1VbJtt32AAoewARazUtNn9mOKZ5h4wltZO7q
	 fIyBQmUbaY2YoerXmXMI4cG86LmQqLhfKzz30GnNhy9qhSgp47PEn/yhy7q2FdDFKkKe9
	 mWaN7PplMft1zncO1YAdnFaw5Msp3ihK3zrlBp5VIs6bdiMclmljYk8F1dkKeyC1tOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J4uZS/bq";
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E9AB606A322
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 01:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E9AB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4uZS/bq
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3ac78f4c10bso6001820a91.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 17:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796260641; x=1796865441; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8ug3FWwG7pRxXWBElbwPBqkc9KsfhcOzAJ2z/QtfYww=;
        b=J4uZS/bq+gOWU+T1wdUgUZuUMWwOjtme3DAQ6NJskVaADYQi0y1plvJMd7cbYvttUe
         M+3oSnZl3g+o/4QdL2qcqi+82HTCh2CyxJP9IlPOhVeoZxGN3A3+FbrhmpWcyyJYXeYL
         kc9rkYFRLArlD1KC2VVmP2y1rBKaWJjyPuMx8ccNmKSqi/zfzmS7Y/RRBeqUIL5J4eOC
         MAQpFjuNz7JKtXTfvVnI3XRK0R22/3e0re2yKASRw3bbRB0uVNRUoMUxC62sRjhDrxVF
         YpcvipugEwThHE+GS8reaO3eRepPXQjleX3NEj0Dqw1fsH6VNfYD7asoY1YF/s7gpFOd
         GSYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796260641; x=1796865441;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8ug3FWwG7pRxXWBElbwPBqkc9KsfhcOzAJ2z/QtfYww=;
        b=AXpBc/ESd83WI5HKG2nsaeQqz0xL+FQ+FEh2wo6gh4ywiotGXpLPZ+VVU5Jqx1y2rN
         PzdDqQ0f7SZOYZjSdrBavs7Zv5eZQu4U+jsi+ajv0U5oMZEY4XPBTnUJR+q3JxQwfYJZ
         Hm8MO6lhBEMYU2upFlrG+ssJlw+0GSGFeUfufPKARdlZymyoH31UtPR8mqNTnxYOTZSx
         P8lHz54shT06DUBunkBqN8k8FUZKbX4pYf7O8fueTjt/3A7cgI6LPDLHa7IL+qpZrkbs
         6ZBnjAbeybhpMrFlnuxAPfEhh575V5z0zPijoiZh51pTdE5EsogZ42IIcEperlIYLy2/
         KjLw==
X-Gm-Message-State: APuU4Z9YopxAQOzBv8h+qBLs6xzNKLHxIfB5JrJekuHK7icHtI11Cllr
	5v5p3Z/r+EuoqCci6x02dDJwD++P2ca2OLV0ODOBmbBi1fp/tej4m12XG8xMgw==
X-Gm-Gg: AZFdTZdziDojy16BWZaux938JdxcAiVsDDOlbhSbNSO6fAc0fSAtmKy+blyJZEDut42
	zigwM3fhs4SQWQOtZNGliGmmNda1BRcG6MqDEnSVze9K5MooBjUghV4hi0LbVcmFjh4emQ9n37I
	xkbecnQAbASw+LO8HoueyEj3dsmNn6SBddXmTjqtSpCt/90GbGTbre1lLy1JQ5Z9dyCujY5ZnUq
	oWjVKtrfh3Z+kVcbimvo5xgRhr69XnRQg8a5OlCgTKasyQ3E152ugUFHURJJJKeRdcpqSwifVVn
	EXPQpNDTD7h8kNpiYhXvGbXJFL4R1aVRTSHtMf2yNGhdxpAIdBq/wv2OtZ21+o4zvoTWT9PYzbk
	lDnTCMXKVLhOY5Hx7QSU674TE3m3LmUqeruLbN4lDuZe4IRXnmK6U+Xp/6TVQoHDgpl8L8ANfVt
	iFc5/AkamQeH07kswD6lRbSQY9sDqVB5CJQYxpTw+Rh240hsiO9VsD7NAWDKBnQQ+x7DvWij1Wv
	r5CeSEj9cFARuGAPPx/3tBlIHw1s247UnfIM6LNB87mZoBvL5oljuIGKhzUHbSb
X-Received: by 2002:a17:90a:e7d0:b0:3b0:aaa3:ce8c with SMTP id 98e67ed59e1d1-3b41c8debe8mr40559318a91.14.1796260640644;
        Wed, 02 Dec 2026 17:17:20 -0800 (PST)
Received: from [172.17.0.2] ([20.115.229.245])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc8829sm23079373a12.8.2026.12.02.17.17.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:17:20 -0800 (PST)
Message-ID: <6b10c320.202056a8.29f250.4a3b@mx.google.com>
Date: Wed, 02 Dec 2026 17:17:20 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1711509458095782879=="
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
To: linux-bluetooth@vger.kernel.org, cochcoder@proton.me
Subject: RE: Bluetooth: LE connection event length requests
In-Reply-To: <20261202235641.3242127-2-cochcoder@proton.me>
References: <20261202235641.3242127-2-cochcoder@proton.me>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1711509458095782879==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1230005/

---Test result---

Test Summary:
CheckPatch                    PASS      1.99 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       PASS      0.36 seconds
SubjectPrefix                 PASS      0.10 seconds
BuildKernel                   PASS      24.27 seconds
CheckAllWarning               PASS      27.68 seconds
CheckSparse                   WARNING   29.23 seconds
BuildKernel32                 PASS      24.31 seconds
CheckKernelLLVM               PASS      24.53 seconds
TestRunnerSetup               PASS      563.71 seconds
TestRunner_l2cap-tester       PASS      15.50 seconds
TestRunner_iso-tester         PASS      13.63 seconds
TestRunner_bnep-tester        PASS      2.84 seconds
TestRunner_mgmt-tester        PASS      85.05 seconds
TestRunner_rfcomm-tester      PASS      4.15 seconds
TestRunner_sco-tester         PASS      5.14 seconds
TestRunner_ioctl-tester       PASS      4.30 seconds
TestRunner_mesh-tester        PASS      4.12 seconds
TestRunner_smp-tester         PASS      4.00 seconds
TestRunner_userchan-tester    PASS      2.88 seconds
TestRunner_6lowpan-tester     PASS      4.05 seconds
IncrementalBuild              PASS      40.25 seconds

Details
##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1275

---
Regards,
Linux Bluetooth


--===============1711509458095782879==--
