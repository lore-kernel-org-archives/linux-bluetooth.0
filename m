Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049106;
	b=n96xggdbwSY2zVKN6PS5UZH8BFRCG352uSs7IxJlhkZ8e12V1PyvRoRbrUKEH/gOIIgR
	 HLXcCKQO3TANjE5Blip0w7TWPxBAhy/3qzksgcZRMQsEwBDbIReM05eH7ksYkSURZ2JvE
	 Eimm/Ax1FY1sIFxPdVEPxkutYBChAqPpnNkP2zGPm6n3pPmUumcC7kISTjNOGGv5mLfMt
	 Pq7eyk580DwHberbovCYH8ht2zgYSwl72x0VySMVRsEbsQtg4QDSk4xb9v/6NT1BWrYMh
	 R9/kMoQURilhSg/OBpoMGQVvt7RlyGlTcPtbgNBCuihZ9xBO3KIJ01DV328Y4GJsW1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=7wTjTe21KW041ue+qZPM18ayMqtj5hOZZpTZM4TxLJI=;
	b=m8ERRmuTj/IJU07cr3OOtcFrr4bAeo12oB4uA5nxRePxhmU3XHG4P0yX68STU487zxf5
	 97/fRfF1DBAgE7gkuH6GU7qwbVF/nty9EoVXlIPjUxCMdRhw1qLsgV3e9K1xFtTRfrJWf
	 VGW9ZQjX1Y/lWJ9HjEPhgTDFqCNGGbpRdhvf8NCYpZ+bfX+7zCJELEh4sqjzXww4hXZ6T
	 /IZ0Lg/zKpkWpd1cCZRCJMYHueQhKSenqxF2k6Zl6xV/+y8oaLokOnWm6SBsQgSn5MJ3A
	 1v7Sa1kaYCd/zYyk809QFz24nseLHQcxVKTBI/LRuaQJmhDhMxmq3gglVcy5bOLk0DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SzbCxiDd;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A52FD606A31D
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 04:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A52FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SzbCxiDd
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e9316550d7so231385b3a.2
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 20:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797049105; x=1797653905; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7wTjTe21KW041ue+qZPM18ayMqtj5hOZZpTZM4TxLJI=;
        b=SzbCxiDdvloc7w4vJQbVmuKpy6HG66p6LXWPy5h9x0OqneNXZhfd7rtWIbI57XhNza
         1lfjxVqTSpWP5em5rA2XwA/NZFr0aXEnDXwGHmNgEB53SLg4SoGZ+uZoR6t7s3e543BU
         Ad8PoklIDuS95aBgvTsdAGNihou+VsRY1NgWwzTv8Yh1p5rDmiECoGvPp7GP4FhhkQWm
         /NAHV1WseXRVpeVV+K4FDYJPJV4FR5O9hA21okBbNm4oZGTE008S7KSjl9Rvx5L+9Jod
         +t7flSbMdbjB75OBfuFGvk0brHHGZjW3FXiIRcj7zeiWP+zY+Bvsl8jCaBzUEtn0mocU
         vWbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797049105; x=1797653905;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7wTjTe21KW041ue+qZPM18ayMqtj5hOZZpTZM4TxLJI=;
        b=LoIYV2lYceheanVoRSzQkhf3ZC9N+MSU8yqR8qhLLl6cGaMvaZErHTgj45Cc5pA1I2
         7aQ2d1huIi1Tu0KBlNq+EeEla2D79OroMbMe97JQk2qJtU85Ke4WhnfGOueXfBpCWq96
         +6Ln4oFnQeOwzeRhOJl9ca4JM7cJCBNhpt/ywsOK3fFzDPHsdaIEbgKO3w0wImZ0tKGY
         p7K1C4/ZCwqm3RyFp54oHxstuGidhV5ofiD3GbYciy03HkB0Y4fuU9VBOhS9zYnoZ1xe
         bRW9KIoeZhrkQaxAR0NIWNwp1PPQVLQ3Ib/I/7ZgXKBuKdgSvnK/Zt3pJlL26rkVL1A2
         FA2A==
X-Gm-Message-State: AB4q+uFr0NdZ+iP+6qeVZgKKyd4nb8qb1h5wVwGRPGhib/DBWJCL9DG4
	QsRk9oQ3FYQKKcu1EXSuOtvUcW/GIChCGxyw6BaskxZR0VIxLf5r+gJyA1GCU8MO
X-Gm-Gg: AZFdTZfk2a3oAswNmRRIt2rOHOZSNny3hA7JUmvBljs6h47JLVbuiZupheAPGTtA+G8
	Y1i71Y70/ehcFU6D/pFB9yvtM4KJs64hLDMBIYnicfZlosmyT+pyqoLOV8la5Ilh7fM3kV1JAEq
	v+yxx8bfshI1w5Jmvi97KVQ0ovqnJgmX/4etc/piFsDX11umyHvUV31gpzyL294cGIcLiEd7sqE
	Ls+1uPs9ZTM45iiNWDnWT9o1W2NdAj6hb7xFRa2zRPunhaJmtr+QvUXJzHabPWd6O3BVOZe8vDT
	bZbWGmcF1vVZkTmNCCfU458Veeb4dtWdNgPyBt3gHFde0xgdyyPjDvqjKddDVfaU2CMrLIaU9bN
	sSqzZCt0O9rS7xISadEw3oYZnzT6zSYz2PVoSqF5LeHVm7geryegSERlwc+JSn9+PCbWFaaUXC1
	Io4s+gNxQ9lBq5Gk/wqbh64lnHFVaXvE7q4GCp4eMjaEw9eegefDh1Xv+3PNx28hMbZ4Xf6Fdck
	03gIy6mZOBgxUOBsspYnrqJY0Yvt+4vtcWGsM1uVQv0iTomnm1jkb1KMGm3fiQK
X-Received: by 2002:a17:90b:2d07:b0:3b0:a970:caad with SMTP id 98e67ed59e1d1-3b8ba6acd53mr3936765a91.28.1797049104994;
        Fri, 11 Dec 2026 20:18:24 -0800 (PST)
Received: from [172.17.0.2] ([20.120.158.37])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc42d334sm3239516a91.3.2026.12.11.20.18.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:18:24 -0800 (PST)
Message-ID: <6b1ccb10.db06b6bf.18c76c.40e3@mx.google.com>
Date: Fri, 11 Dec 2026 20:18:24 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8812689155885000710=="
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
To: linux-bluetooth@vger.kernel.org, loic.poulain@oss.qualcomm.com
Subject: RE: Support for block device NVMEM providers
In-Reply-To: <20261211-block-as-nvmem-v17-1-ffddcc5eeb74@oss.qualcomm.com>
References: <20261211-block-as-nvmem-v17-1-ffddcc5eeb74@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8812689155885000710==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1240146/

---Test result---

Test Summary:
CheckPatch                    PASS      2.97 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       PASS      0.37 seconds
SubjectPrefix                 FAIL      0.11 seconds
BuildKernel                   PASS      24.61 seconds
CheckAllWarning               PASS      28.09 seconds
CheckSparse                   PASS      30.15 seconds
BuildKernel32                 PASS      24.44 seconds
CheckKernelLLVM               PASS      25.10 seconds
TestRunnerSetup               PASS      572.13 seconds
TestRunner_l2cap-tester       PASS      15.90 seconds
TestRunner_iso-tester         PASS      11.62 seconds
TestRunner_bnep-tester        PASS      2.97 seconds
TestRunner_mgmt-tester        PASS      85.07 seconds
TestRunner_rfcomm-tester      PASS      4.27 seconds
TestRunner_sco-tester         PASS      5.09 seconds
TestRunner_ioctl-tester       PASS      4.25 seconds
TestRunner_mesh-tester        PASS      4.12 seconds
TestRunner_smp-tester         PASS      3.97 seconds
TestRunner_userchan-tester    PASS      2.89 seconds
TestRunner_6lowpan-tester     PASS      4.03 seconds
IncrementalBuild              PASS      43.11 seconds

Details
##############################
Test: SubjectPrefix - FAIL
Desc: Check subject contains "Bluetooth" prefix
Output:
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject


https://github.com/bluez/bluetooth-next/pull/1350

---
Regards,
Linux Bluetooth


--===============8812689155885000710==--
