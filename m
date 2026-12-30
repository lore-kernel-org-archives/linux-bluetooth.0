Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656194;
	b=mLi+e0eAJcdYdobFqMutVVKoszkKDkGDmIYk44bE2WeXfYnM4Pqbp19G7ELKFs+ko1IQ
	 1Ql+ew6+XX8AswJYH9Mjltrb+8l0SxLVD1kPxQ1Zy82b9PXTK/EIAOeKPc7HGL2s7Cv39
	 3jbJXNKNuWWuNH6miSq+yZ/k8cg4xouW5BzwBP5RHVgvapMhnTUBLYIiXJmIolY3kWWAO
	 xesHbx6GjtQljIi3F4CoMh03xFDRDgdbCtZ9LBhFcJasFdeq/ukX2zAheFy0CBhBUpOO6
	 YLLX1pqLqyVbYo8iHxv6YMXW8/UdznIva9A1U8gzA3TrCxSA2G3ozD3W/HDA1fqXX1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=vtVkGwwlfJw/QFTd885v4x188/20VQAJeMNL4tnODa8=;
	b=aJQDnd5hl/xlKCmut+uVTGJBx+2rB24cDPLaLiiwK7xMDruBdFimRdaNB306vIycKL/u
	 HN+0ctWHRnZ5phtBTPrK37x6czHzGCqNA3WiIU/fLFHXRTEJlLZnJfq9e2/veM68GdvCN
	 a2KZdIBPhCE5ycYR2pX//BWiXVw+GVOMtVDboEHKKob+v7uPJCV9j3r18iX3wby0SPy99
	 1dX1C+2my4V+hWb7Okv4t8frrEZqEs8v8fx3Y/qE00Emt1xpAIdV9G9KXMnXm2cPegeTi
	 bbCuTfYO70Z6RXziGTH+bYKwIFZHE7BCust+mY4bQXpLYubEX7oaE9SXi0TyMF3/rsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a0XyunrO;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F61E606A31F
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 18:43:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F61E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a0XyunrO
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f77259413aso39046575ad.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 10:43:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798656192; x=1799260992; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vtVkGwwlfJw/QFTd885v4x188/20VQAJeMNL4tnODa8=;
        b=a0XyunrOX+IJniMbhFCouZTOFd908ZHz2MC/d+pmCf14NzdRkK8ogf2iT70pTcmuZ+
         UQ0346Dx2yGu6xl9IuXK9yanMUco9iu7WRMpvR+vU1QRfzEagLYrvtbZ0ITJvf2JqnBf
         PKucT8cy/abWr3FGkjjnLPZPc7EDNa2rgzWJgkY1V0ceAHEfPT6eiT92XpEjIkQz4Smu
         OGpXNIFnefuv5mbwpQneuAKFF0vQ+AQ3CiJ0kXyhjxqGHNgx20vn6Nr2UTjCCD9RWMV9
         BZZaUem8HXHehoEHm0AlxFWlxr2k6krY6TIdKFyW+mUQQlCkZciNT/EYXaFd2/X8cgQR
         31Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798656192; x=1799260992;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vtVkGwwlfJw/QFTd885v4x188/20VQAJeMNL4tnODa8=;
        b=r16KCLhsxPqIEWHE/BHHC+cwh2oRRDR2UzIqxndeysIf04zA75vF2YIPLkjQsJyYlY
         HRKLu1RmT/rDOlq16e/B5B9RDVsYBcJ6SnqokgvisREp4DKm4ZHzrOdskHZ+1vNvQnKe
         KVa+SYS/eKtEPuhInqCGOPgp1yCVvNQMZoseiAAWtX7leGD2QmI9x53WTQadsJsrkwP3
         v5HeMO2uJei7Au3pW234Oz6oNMnAOpmW+wAyvFj8Wu/pDpV0d4q7oaSxaSouFM78HFh1
         iY12bqpXda2k56ZlN/Dos9ycng3ydWIFtAJTUgSG4omcvB7iZnJJNjVdKYrHIS5YCsmR
         gmBw==
X-Gm-Message-State: AB4q+uFE2rI4lzimtkAlZQHMobMwhreay+CsFV8/QbSiw/haZEwqPESJ
	Ph6DjtNqyhh/xMwIMvw1NZBv00uNCYTgPn0WLulQ1G6IlVhYJTHRJH5pzQP/AQ==
X-Gm-Gg: AZFdTZdAn5dDDPog2hJ2KFdmus5yd8hlKHxLyOk4U/Ev2FUDy87oi2YoPpCDWxxnLJC
	tbbtFbJviiKUFXDOXQXUQL76rc0sieGI/DKjE3JXzMeeUC6CafUKakU/ZG73B4HntCX/3QW/xln
	qe4q9W6chxy4nnW/LPQqYViNfohmjn+P5AReIivulAsbrmBAei8eCqKS0w/HB5UfB040uUDsdYN
	njCAaHrffUuMYrNnBgbQtyS/Nogt/4C/0AUj+Orke/bAydhaq29nLTrCFYpGxiRAqTX3ikzv/Cb
	uzVpwfmguk84gkVBxWgvcL9NRAZA0rPnThFhrITrXFUmjOdgYgBQA+uwIoI1ZxEIR71OQDc2zr3
	UFV+vAh9Ivk984ArpvFcOvKJ0ojtym2hM5U0UGnhQyHbGWYW1wswvhnZJ+mpodSW6rmm24dWCKG
	bZVRf4jCgg+PiIaeRtWUSO4DFisIWlU8UsNxFmWLAZrCnGenazTKV4ftSWGdj9/LNmef4RUVJAu
	zZcmlw8adkNlXkGKLmVBS8z3tPJI0cBxK3ZsVZUGG7K/SsVPCPRBfBNa+wNifB5N5595yWW3KZM
	8auupK3+j7Vdj61HZ7Dq+pRQaEgO55BL3yPpjAYe9MquHx+SD2INWkNI/IxU2g==
X-Received: by 2002:a17:90b:4c10:b0:3bb:a235:2ca7 with SMTP id 98e67ed59e1d1-3bbbb2255a9mr19371401a91.22.1798656192359;
        Wed, 30 Dec 2026 10:43:12 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-163.us-west-2.compute.amazonaws.com. [3.42.157.163])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb971ad0c3sm24074671a91.1.2026.12.30.10.43.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:43:11 -0800 (PST)
Message-ID: <6b3550bf.02d01a97.1bf25d.8e90@mx.google.com>
Date: Wed, 30 Dec 2026 10:43:11 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3869826875749902678=="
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
To: linux-bluetooth@vger.kernel.org, 0xbeac@gmail.com
Subject: RE: Bluetooth: btnxpuart: run ps_cleanup() after hci_unregister_dev()
In-Reply-To: <20261230153432.1757162-1-0xbeac@gmail.com>
References: <20261230153432.1757162-1-0xbeac@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3869826875749902678==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1257157/

---Test result---

Test Summary:
CheckPatch                    PASS      0.39 seconds
VerifyFixes                   PASS      0.05 seconds
VerifySignedoff               PASS      0.04 seconds
GitLint                       PASS      0.16 seconds
SubjectPrefix                 PASS      0.04 seconds
BuildKernel                   PASS      20.80 seconds
CheckAllWarning               PASS      23.31 seconds
CheckSparse                   PASS      24.91 seconds
BuildKernel32                 PASS      20.85 seconds
CheckKernelLLVM               PASS      22.55 seconds
TestRunnerSetup               PASS      483.48 seconds
IncrementalBuild              PASS      19.41 seconds



https://github.com/bluez/bluetooth-next/pull/1479

---
Regards,
Linux Bluetooth


--===============3869826875749902678==--
