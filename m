Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936897;
	b=EpbXHLgnCC3VWv8Je5VFEDAuq7SdX2MGfhUQWDixN8VK4Mc7tzvb6yIJeqAeUhKkEHZk
	 KXy9xe2v3EwASIkPH4eTz79tpE6MWLFWPekZxgpVNntJJJ9KVo+rLQxa+z4rhpydyvLvP
	 1CwUveHSABWyNLXWSr0aOTO2eFVAf1I2ycVUuqht6UDepvUsZnf1yFZZhP0b46WpWJyPk
	 honEgH5oHJZlMvf4KHutqZMySs9C33jtXjbUEoc1rTBSrBvSrsiZIP8an3SwirGl4uSyg
	 kheYfVnBwHJ3JGNUynmBezdC1LHhgnOu5j23qkcOB0Kr5sDVEUlO3QexOZLy0PF67cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=23aJXoeG1+KP89g5gVVA4F2X1Kxpr3DCSsqY0BwDbO4=;
	b=owXpMg8/BDVcuEX38gV40gMYaZtWpJZo2CrJLCxjii25+3CBz+T6Q3WniVJGhBsFZegS
	 NR5oVkciNZmupiwbOO2iN2W7tMKs/8DsXXbpj+j0A/QTVrQJG4+NQEtSzHJ4voCTxyaNC
	 oAuY4m7IsYPFOQCT4LNc8DLb2uHcOjCFOLDZypF5BxqoUGGcJ6+kXjGY36Lzfi2444A9v
	 G3oayO0j1vYSy2SnpgeGW70w01Go7zzDJfmRYO8S2Jo/k3rii3ly76opuOrmf1XK01lwn
	 SJck3gMWEeX632B9TQZ/EobCfdvlHRPpYcgbjlor9qkt4aRu6Ib2tzjuoGjx8oVgMMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zvo5bvYg;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0993606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0993606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zvo5bvYg
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-949680e6d83so20428285a.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796936896; x=1797541696; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=23aJXoeG1+KP89g5gVVA4F2X1Kxpr3DCSsqY0BwDbO4=;
        b=zvo5bvYgBQcRDajvqAMcFE1CJn6K9yDhDQrjejQo7AWehQIeW3WkPGQq4lG0eR1IJW
         nr1fjOHNPBqVb8KksHQx/6NxCXxUQlzKmj7ORrOyv5yzT5Uxm9B7TU2k1qVHYNpWgHxv
         LKWBngXHld+7GJdNrssbtlsiOaSLECNXwaA3wQaF7i+BP8IFcbG12BPZT2Uci4pYsnF3
         /3sOzKyHfv0bWQUr1CPUnirKMsm52NLG6RYvGNogapb2gtROYcQ/RLe5soTtI/+j+IXr
         3DBQ5rC7JlyyHnYUvT6a2UQfpNia+Hgtv1pNVPYhVCLr8uVrO9GOXWqVljAWCh17cUd0
         nccQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936896; x=1797541696;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=23aJXoeG1+KP89g5gVVA4F2X1Kxpr3DCSsqY0BwDbO4=;
        b=fK1Nmho5Y/acddNlPP/IhzOqSIaoUSavWmuizP9iebJxhQ13350VyibiXLLy5zQ23d
         5kTVj3hCVvtT8BsrGQL8sEnaXv8F6rJ0IbVGaTPFuRXwPP+7JmiiI+jcmw3kN2yADggl
         4jrHx6TMAX3QxB+1CBM8H1G0qRxCncF/EV6eazfqPPopdXqHimoiiZN/TkxCGwDHXk9b
         h2xROzmo0A4E+hqR86BCVflvGz8h1RcB7yz4r3cnyOTo50VIngdOsV4Wf806fv3nZrJb
         uOyAZEolz5OkwGkIT53JYGgA9s4Y9riTrc/vtAlyiSnw0/8N9gL/ZcMcaDHHuQO4H09t
         D0gw==
X-Gm-Message-State: APuU4Z+UN1UC6dqsTctTM/E8qjkuo7wlSFzjnsjJXx9Jv3NyK/7rzNdU
	9acEA0hAcmYz4DUrJmlARFf6+4nbtWAV/3eA63LvOclHtN8yBTfBe46fp37Q/Q==
X-Gm-Gg: AZFdTZfr2iXx/gHksIh8EQYNsg4WPsWkNQVosgCqBhGZa/EoxZ6WVVSgi7ebxkInkuP
	Kij7QjlJ/U6jOzadxPkcZa0CGl8Tcz3oR6udJgHTSgTwClfMiAMBSxACkTIHdhSsej/01i8gpyQ
	VXv6QqIQ5h/tM5nPCmAtMI1g/z2I+rezDQ4rbJgwW8vVx0YYrLvfFgjrsicgZThKodIlqJAfGon
	QDhLEh57ypdnBsrZCnK02uHiUmcR83s5iyjMJgrHwNeQbFLrakFb6otFejrFWXiNRZK0xmKaQPt
	LluUA/hzjVSLt08tATN5qwS8gUYmxsNd43cL3jpU5U8cS9FU+7w//boCTf6W0IFJZJ9GxXF2xtW
	sgWRI+6HCnCdoDlQ1lyz2NPyar+LuCPkFIRSGQl689o7JebKaFcuUxWMewUKJ42InVqa+L1LRUh
	fqxfZ7UFcTtKiAdPGelE1Y132KYTfozbJPC8meuc5DwV0yAheOVcFSlWSdf+Sj7v9XXIssuS0oZ
	5EVuac+y23b5yGEme460AI4Fvg7hdGK49gksUDVYz7+faJ9czhY46x+xjl2oCo=
X-Received: by 2002:a05:620a:1712:b0:94a:d2a3:8ca5 with SMTP id af79cd13be357-94ae6b39134mr47717385a.10.1796936895717;
        Thu, 10 Dec 2026 13:08:15 -0800 (PST)
Received: from [172.17.0.2] ([57.152.36.203])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae5112d38sm54193085a.42.2026.12.10.13.08.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:08:15 -0800 (PST)
Message-ID: <6b1b14bf.b6f8c87d.11455f.3070@mx.google.com>
Date: Thu, 10 Dec 2026 13:08:15 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0815448444842290830=="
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
To: linux-bluetooth@vger.kernel.org, artu72@gmail.com
Subject: RE: [RFC,v2] Bluetooth: Add a default CE length for LE connection parameters
In-Reply-To: <20261210-le-conn-ce-len-v2-1-a15b9d02a44d@gmail.com>
References: <20261210-le-conn-ce-len-v2-1-a15b9d02a44d@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0815448444842290830==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1238181/

---Test result---

Test Summary:
CheckPatch                    PASS      1.66 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       PASS      0.32 seconds
SubjectPrefix                 PASS      0.12 seconds
BuildKernel                   PASS      25.13 seconds
CheckAllWarning               PASS      28.43 seconds
CheckSparse                   WARNING   32.11 seconds
BuildKernel32                 PASS      26.92 seconds
CheckKernelLLVM               PASS      28.00 seconds
TestRunnerSetup               PASS      623.14 seconds
TestRunner_l2cap-tester       PASS      15.95 seconds
TestRunner_iso-tester         PASS      12.29 seconds
TestRunner_bnep-tester        PASS      3.02 seconds
TestRunner_mgmt-tester        PASS      86.68 seconds
TestRunner_rfcomm-tester      PASS      4.23 seconds
TestRunner_sco-tester         PASS      5.24 seconds
TestRunner_ioctl-tester       PASS      4.39 seconds
TestRunner_mesh-tester        PASS      4.28 seconds
TestRunner_smp-tester         PASS      4.21 seconds
TestRunner_userchan-tester    PASS      3.06 seconds
TestRunner_6lowpan-tester     PASS      4.20 seconds
IncrementalBuild              PASS      25.21 seconds

Details
##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1334

---
Regards,
Linux Bluetooth


--===============0815448444842290830==--
