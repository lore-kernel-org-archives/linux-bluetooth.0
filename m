Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046649;
	b=pZ7OdYehML1FPB0+AhMTP/tKkvdyF3O6clk3z4GK0z0gZvHlDBm/CQVzInlfvZgoQ5NL
	 xXTwDpsuYaM8eQMByEJSoeRKnq2LCOCci1mzfQ/VPc0KNnuCtvmDLmYTm3GIhDjGnbTYL
	 oyjmzLWi+6kdsWH6HL6DPsu6efGniLM4rPvihmVEIOjdEXNqp+2EAY5mytNz9YEMm3F2x
	 b4RNc0b/EFUOdR1kFdP6ORyPV6SOU157klhOelfqyZPuREjWiwzGAn1nIK506X6vMVMJU
	 KbXxf5VWQ1j4/oOvWOV4gXiSpyeroHIR0ujoa7zeeauhvrQWrRODeq8Hmoq5ZTm6koA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=2aoIa+uf+SuOVRzyrId9yVldkYBqQV8PCf++RYnF76k=;
	b=x/TJdCS8JylYBgGvO+HygpvyuvsLqSu9FC5IrbWGvzkjgjRdw0RIlUewjded6AZp7k8f
	 0EvxP/Y5hN5Pxhf/IfDW4Oe7qWAHIX7uEhZ9iiA0QdfmYhFZL4Vdfr1Q+oD8fnh9KvUKY
	 mXWmM++IL3Y/BiuzcrIb2kIlU/eLYPoyd3r2O1mJpb7d9Ftwb5u2KdQ6HFAmrJBqMkFHT
	 H+W4WAXAUYFZlBaRzaIsuMEqc3eKU8lI3QdEd/cGkpGDnGOggla4EeGm8DxlNi2SvULCt
	 B2eX0G/iKYkL2W4K94sI94m0HV7q8rRR/+tnNLcSkFXoJqREsddtcvhJnIWpBh/yAKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lW/yJq5Q";
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD518606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 17:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD518606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lW/yJq5Q
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so1832798a12.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 09:24:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798046648; x=1798651448; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2aoIa+uf+SuOVRzyrId9yVldkYBqQV8PCf++RYnF76k=;
        b=lW/yJq5QsOQYvIQjC2zYLOflPJvs9B1cP3DzSvx/98N3zMG0ciSvHdUxL30Vd5PocC
         Jy0JmgX38mlKjT7ldot6lOTA+kTXJPQbTHcuqEPHPzFXVqWfUb6DYula9DS0avGVtJ9E
         5uAvDmj0B/93DoyOJwBh9VB2dIJnPI2dnY/cVjt9psOCIqEqJeetKzIRaaxZgOGND5ga
         zWPcjIb11BDyR1AE4e+px2R7lfv+t1uPBmi9FWLXLZKVvnCnpUb+9oL197Aga+XTtmTG
         XPS/nTQMhPJF4J1QhdloF4ifUcaIcPn/P7PghyT8u/fc5AjdT2AdyGpUFUR9Nn3RbkUH
         4QKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046648; x=1798651448;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2aoIa+uf+SuOVRzyrId9yVldkYBqQV8PCf++RYnF76k=;
        b=tvUALgqmuHVk+GnQ3Pa0lOfEBeRjft1lDizFmo9oEt6wxYr843WW5aSDrfEBWzBtKh
         qolg57mS2bv/JMcPE0RCAvn53KVSCbmrQzHMTCGJoH27jIdn4xlpyHUe2Mw3Hn2B4Gqu
         0TuJTHoWCN/lMunVxmSrHhERAbBgl221c45pUv1wfJv3XWkGKem0yUDH0O9+lG8IGQPB
         j/9Isd3meMqYfEcrOexbH7n/tXn8Cv/c9RJtorxMTdxVIr6m3EqvCOoyIPI3CeTb5z4k
         NZ7Bahe8GdLsh0qF4a9G/qmI1QT1IqAnkEkkAgbO68xXEVSHuouuuSvB1HDFkLs4QD76
         QGFQ==
X-Gm-Message-State: AB4q+uGOqTniOVZ0+d3zB21kdLgAhd7nzWAvsfVzAeTnnvyqu2t8IBWE
	z+bAJRD/ZxwNllLC6URVmqPEeZwxkonfsWRO+NuEecYtq9PAEYq3IyAvpCmQOw==
X-Gm-Gg: AZFdTZdIZmP+3UN6pxnthmy0oKcBs/6YRaPXq9e+tAkqSyzyrorFxBXKgu68LGfXCi/
	Sgrh00soN1gHTQqUKyGxerl2+tn+Av3cBA3BceY+L9JUhvn6XEwYRUtvzktgifadxaoSWKOS58r
	yjs43W48ADNfumW8RaWOivkMNVD8biH/27qckL9P5WAUApmDKJkii9+ItegJEhdoEDXHajy7z06
	DMe53AWrmy2E4Cag40dBZWjMWvY232zChPiAEZrTZRYyTUQX/ZlSAloLqdnUlPA62OHozE1TiMO
	WARs+tFFVO02nKuznaiRPhNEjVprKtk7Yf1dGj9HQUIKXazx24r/94CiqOoas1Px5EtnPej7dIF
	y3tzEdkRaNAH/F4imGyKIouy+9d+RIHa4kstwa68fyjAJ5z8LgWrjNgjBv9lhIDoajeKrII0CN5
	u4+hiMMMX1AIoPNrRWm/gempgJBzf68JE+5r/xYvsrKw0G3yIqxWjY0GW1yWGJMb7xwztoslw7b
	7BlwORrucZNBmJaIbeSx5X+hMb19VPOIIu7IDg/ST1oAlgQqvschc6qH24OEl/97ecp/6TPYjC6
	miGfONDeiwW5ngo53dx+1gTh5fJhu1jKYro/+b42dZYvtYNulUv0fFJiRNUNJf/CIql/wHFN1t6
	y/6++0Xc=
X-Received: by 2002:a17:90b:380c:b0:3bb:c759:200b with SMTP id 98e67ed59e1d1-3bbc7592293mr5708794a91.13.1798046647934;
        Wed, 23 Dec 2026 09:24:07 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-171.us-west-2.compute.amazonaws.com. [3.42.157.171])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm23672434a91.6.2026.12.23.09.24.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:24:07 -0800 (PST)
Message-ID: <6b2c03b7.ba667c5c.14375a.c190@mx.google.com>
Date: Wed, 23 Dec 2026 09:24:07 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5314408001083299817=="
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
To: linux-bluetooth@vger.kernel.org, 17868388227@163.com
Subject: RE: Bluetooth: virtio_bt: check Realtek ROM version length
In-Reply-To: <20261223140246.69574-1-17868388227@163.com>
References: <20261223140246.69574-1-17868388227@163.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5314408001083299817==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1252361/

---Test result---

Test Summary:
CheckPatch                    PASS      0.41 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       PASS      0.18 seconds
SubjectPrefix                 PASS      0.06 seconds
BuildKernel                   PASS      20.65 seconds
CheckAllWarning               PASS      23.90 seconds
CheckSparse                   WARNING   25.18 seconds
BuildKernel32                 PASS      20.80 seconds
CheckKernelLLVM               PASS      21.31 seconds
TestRunnerSetup               PASS      491.64 seconds
IncrementalBuild              PASS      19.89 seconds

Details
##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
drivers/bluetooth/virtio_bt.c:342:25: error: no generic selection for 'unsigned short virtio_cread_v'drivers/bluetooth/virtio_bt.c:342:25: error: incompatible types in comparison expression (different base types):drivers/bluetooth/virtio_bt.c:342:25:    bad type *drivers/bluetooth/virtio_bt.c:342:25:    unsigned short *drivers/bluetooth/virtio_bt.c:342:25: error: no generic selection for 'unsigned short [addressable] virtio_cread_v'drivers/bluetooth/virtio_bt.c:345:25: error: no generic selection for 'unsigned short virtio_cread_v'drivers/bluetooth/virtio_bt.c:345:25: error: incompatible types in comparison expression (different base types):drivers/bluetooth/virtio_bt.c:345:25:    bad type *drivers/bluetooth/virtio_bt.c:345:25:    unsigned short *drivers/bluetooth/virtio_bt.c:345:25: error: no generic selection for 'unsigned short [addressable] virtio_cread_v'drivers/bluetooth/virtio_bt.c:380:25: error: no generic selection for 'unsigned short virtio_cread_v'drivers/bluetooth/virtio_bt.c:380:25: error: incompatible types in comparison expression (different base types):drivers/bluetooth/virtio_bt.c:380:25:    bad type *drivers/bluetooth/virtio_bt.c:380:25:    unsigned short *drivers/bluetooth/virtio_bt.c:380:25: error: no generic selection for 'unsigned short [addressable] virtio_cread_v'drivers/bluetooth/virtio_bt.c:383:25: error: no generic selection for 'unsigned short virtio_cread_v'drivers/bluetooth/virtio_bt.c:383:25: error: incompatible types in comparison expression (different base types):drivers/bluetooth/virtio_bt.c:383:25:    bad type *drivers/bluetooth/virtio_bt.c:383:25:    unsigned short *drivers/bluetooth/virtio_bt.c:383:25: error: no generic selection for 'unsigned short [addressable] virtio_cread_v'


https://github.com/bluez/bluetooth-next/pull/1435

---
Regards,
Linux Bluetooth


--===============5314408001083299817==--
