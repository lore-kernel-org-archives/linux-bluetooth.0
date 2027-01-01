Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798787572;
	b=zswLaQLRsPYwAlyAct0ucYjDA2ydI04DWIISVpQpL/vSvUbaxvQ1Rk+33DOI48WglRzD
	 y+WZU+Ajv2KpPmLOtXMzjrqJ/pYyh2vTuPMd9XxqneNqAGoqhwdnV6Ckqp0rXvtSIcj2E
	 NbFKQ2P32NXE5hLEMyDGPGmM1eTZVgJLSBVcY7hkPqSyDqbmnsTyVpbfnZGvVvkWdpRzu
	 Yzg75wf5txGB8gqqmH2PedeLJU37pUO1kc5F9Gs9HS+0BATOZfPO6HGr/c1pXnhtrIDli
	 di7eYfPEhJiihvCgD/I8f/uMFdjpWtvjN0VO7hHa8+YPB+rZ3/OTagqLHHEdtsKbanw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798787572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=zb3Oi3ASMJxWUQUyfSIhSiJJrgiu3Cgl0CDdXIKpFF0=;
	b=DInbYsjI/ojzj3ocyfMbhGCcAtBsWxeqSqzPFS0Tr+6WEyQ+k+qn0Sj0zkqk7XxBxLqC
	 mByNXELVKmfEoor9z5IEfQ5G4D7Oyi9yapEU5ejWDg/WJWFRBOo9w2rUlZILjErqWRqfz
	 dNgB2YDar+/R42eYk68JLU5SkC5VmMim//tg3SZGANs3VTv4a8JV+p3yf8GLJ14k/SAcG
	 taa83lA+VoMlpT+8oP8EkPFGiGru/z0BLPNzysJPKvtRvZdETiw06f7F6DuIxNA+jiZAt
	 s6f3CRNHlm2CJjX9gXRqGTZNkqa4ElJBKmJuTolP7cvxyOr3LWpXBT3APKznN1F+5iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGSWh8a+;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11304606A31F
	for <linux-bluetooth@vger.kernel.org>; Fri,  1 Jan 2027 07:12:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11304606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGSWh8a+
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso4464402a12.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 23:12:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798787571; x=1799392371; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zb3Oi3ASMJxWUQUyfSIhSiJJrgiu3Cgl0CDdXIKpFF0=;
        b=CGSWh8a+FIbBF3wl/CIUzP9H+KOs+eCRkbqysloCL3K/CNcNnsTfUa4f1EpNRmevbs
         F48/enrfPoa+JqeR8DJTiaJz8z4Tt1hHlEHJ13yIcsA8Qt6rSs/XVNED/G0i0PgbflZm
         P8P5v+sYkMvzKcmV7wLmkB/DhB01XdsqRiENeL9PL/EkFGxe2SIXGm49oy65z2RVEG1e
         Pc+NxpDFiattAo7vpPl9bZCx2bfqpHrxTCOuVIt97cvPX66Yz80g3p+y9W2p+I9FEJgi
         rD1OHoMCRL3v3n7YoiupGKrAH2+ePiASezhrnAAfQV1QpcDkCtjlrw2rgpSonSiu9qTu
         NPjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798787571; x=1799392371;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zb3Oi3ASMJxWUQUyfSIhSiJJrgiu3Cgl0CDdXIKpFF0=;
        b=aK3WCpEKbQ0QSQMRHwIyexplzIb8iWHpDsme66IVyjjVnNpqNKJOcataNH5O5moyXv
         XeqY6zaqD4odX2gGfOKTlvrdeE3BJmxuH8iXmXAH16ml8XLt2cdNI4JDoePCG/k2Md4S
         2l3kbRGiaBbnBEuR62pxXRHxmJSBEZ8nz1LslsKeZ3Q0BS73w+9+BZ1VrRqt6c0uCDm3
         6Osm6fdcpwFGa2fQgKWmdjVh0JObq3OMICX9G1w1hFRE/D17Z4nbRsMCGZ5lrQY0f0ah
         kjZcQK4aFcNluSo7WZpNaOl2zxScHJlD+I8R2zr0AGhHDYZ5aX7HDwelOlLDlznyv1nw
         nX3Q==
X-Gm-Message-State: AB4q+uF4VEahSpYXTv7MFIJSZOxS+PLzxDueKhoeGVz2dxp4DFm0oau6
	Ggm5E4dPFUOa+1KHFTGv+Y3xA2f/fEEYVpTv7ACinGb7x8hP+hIFEnMC5QzaMQ==
X-Gm-Gg: AZFdTZf0elmOiWfj/au7D4Z3LyssiEC2/KHONR/RK5mTRtxBcjcZUxHlqzLqH8TYklo
	HLtN764gUE9s41YJLl/ZCjKW3ShofcQ/o8nN/aKbQXUVtq4heFmNl/YuyIPcmpaEYf6TMyyBx3I
	ibpPop/UgQvEMklJ1CzBjDnAiGeHhzlxNSuh0xneH1VGHBk/0BEBvoNMA/b1iGcHeU+j7GOoieL
	3yp2nNNLGJP6oPv5md1gYcbvK2zyS993YP4KE8JNrbhW5Z8V62ZypMBh8DOsMFSfDfjlcMRDZGM
	m+BHaOXk37omR0WzMYrLo9PnA0giyNE/6Qz8nLz8nVuzT1uMRyFeUWkWftrNHy6VVqIZdVFEqiD
	EzhXjnFFcV5PFSp3tTyzXWfFc5OdS1VXMtpg2fCbHDgweixGvkwzY1I0PP86cihgGHvWfioGFzM
	RjGTuqbcEVOsNopeB6U4w3a7qezHjUj8TnUDev2GfHnOqXV8d3Rk9qxItiXeRiAWh/ydAmBsua/
	4JqM7FOTbje/H05Rhk5Qh3Q746ZAL+hGoWB6uYRjKsJBHfMwnEOrzadjtBmLvYQVtvYeqIUJjGf
	rnZ6RXa3BAD4kgpXdKiddaw22fjpsn6DRKcCaFhI+lyFADeP3IDZQ7lICHM=
X-Received: by 2002:a17:90b:2e48:b0:3bb:a853:a7d9 with SMTP id 98e67ed59e1d1-3bbbb4c77eamr24281466a91.26.1798787571234;
        Thu, 31 Dec 2026 23:12:51 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-21.us-west-2.compute.amazonaws.com. [3.42.157.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbbae813c7sm54681494a91.8.2026.12.31.23.12.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:12:50 -0800 (PST)
Message-ID: <6b3751f2.ef12e8ba.1ec49.d64a@mx.google.com>
Date: Thu, 31 Dec 2026 23:12:50 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1004024995916725148=="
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
To: linux-bluetooth@vger.kernel.org, cvelas1000@gmail.com
Subject: RE: [BUG] Bluetooth: btusb: RTL8761CU (0b05:1d70) permanently leaks 1 ACL TX credit on every dlen==252 (usb_len==256) packet, causing A2DP stall and link tx timeout
In-Reply-To: <CANqZBDkn1SwBNOOCnTSz3AOgdC_g3ZfyYu+PdFXdn1BSHefbZQ@mail.gmail.com>
References: <CANqZBDkn1SwBNOOCnTSz3AOgdC_g3ZfyYu+PdFXdn1BSHefbZQ@mail.gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1004024995916725148==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: corrupt patch at line 12
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============1004024995916725148==--
