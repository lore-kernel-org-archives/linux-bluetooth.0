Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382665;
	b=1jrM3DwhX2axrTKzFRvMAAcOXp72Krppg+AN+CLKXjA0ajmbPjkp4ipjAdZTwShmZpI2
	 hNbmxU4HsS00/hBWOrcq1ZI3W2Rg/ALg6m/It8cL72OPeCwQVHK2SjEYURFbG4tGqH06y
	 uPOvfk0pEfRX5c9f1373+FVfyXqgyC/pOc0eFY81e36kv/KZ2Ky7MA5k3mthP6XoHRYW3
	 /Lo/K4NRT+iyARxydS3GdTWicBXwrZo7oZTt+lEZvQp6Y9kZkYG/SQ+EC/roG3E5qF0Jy
	 BI6/BXBWxrJ8v+U0S3B0XclutZeWPBks81sM1SlRdLXSNL184WJRJGlNoOrbJwxDeQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w4bwTh7CnlR6+6J15GWJQu3149YQAz/jabJEHwa7QyE=;
	b=fV8PTvBK/NEZYJFk6LY/ouWNapaQV8Wbaq84ynePm2hIKLMYtsw/ru8eL+djodIq1+2q
	 lLfzRddC8R500VJdOlusblOWG/5/24P2yAenOEYvAc2hAg/8/L9cuFL457NBwfYUKTNbN
	 ebXfFOptb0fxAK6QEjG0l1KLwf54x3PN9i6qgfz0R08ctu4C9ccaIa0aDeEOpVD9ksu+l
	 yReyIpAB1Rfx9TzYGgv0xzDGmevrMn8F0ElNIQemK2XmtruOR7DWQCG654jw/dA/RzpWc
	 i9MmRktzFzA2m1eSO016yay1YDdaGe3x8qKY754QMmIayhN+7PcN7nTpNUmHRI3penQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CPInsHXX;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B061C606A31F
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 00:57:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B061C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CPInsHXX
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f4b1592265so7735085ad.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 16:57:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797382664; x=1797987464; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w4bwTh7CnlR6+6J15GWJQu3149YQAz/jabJEHwa7QyE=;
        b=CPInsHXXv6YPo8pRe9FDsQeIGFJ2JMQbQ1Uo4swhIXRd6Vg07Vm5j4USgY6at06hTk
         cBwQC7ITQ2awMKFwQC45heEVugibMjfeUvWEmtQnKvIEys+5NTNH+kw6e61momBWbhey
         eTsN5H3sVIENjSiZf+aCrMgBsTOMnefIxu/hZ1GbpNxokuhCRaG7AcMEI2QSZ2DJNzxP
         jUy/JNHWIKMhFj7Fcu5ZESWliYIGkMMUSaS+uvDyFufIJP10L5Avb53b3HBrvJwhkwcz
         PjddLQptE1G2dJQO/eu/NLi7DD9SO8srVWN8Nq2DJS7Hp97/PWNKopEQG5g1RXOFya8c
         SDUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797382664; x=1797987464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w4bwTh7CnlR6+6J15GWJQu3149YQAz/jabJEHwa7QyE=;
        b=yHxpkIs9MiEXAQkvrWp55jSiEgc/aDOM5VaSIBlatcciGx1RSFI72J1jamxYGXbEKA
         ABCtu3fEQrS7w7271Yzkg9mxzzAAlx6UQRtm4fR/4j/jwP/O3JL/Doz+AtwW2Lz934R3
         jq2RG+riL/DKUsZ8//v0ZiO0p7oO2/C8uOtZDXKs2FY5BMQo6IQuw4FbjXvHoyFfqYqI
         unTJmQJRLurbfMyUJwL+f+rjymTuV3/fUEaoXfVszF2oAj/eQMG1Py2L7RCI3njLvzVq
         KykMVLpNOdatXaGhmv6/YiLzAf5Wb9ZxOIo2L4nzFgV4X/fsJ9pUPTfxhC2cc6W87eDw
         qsGQ==
X-Forwarded-Encrypted: i=1; AL+hErFMb0Q+7FRNutQ+zRuxPVGjsi1sU6iJQWjcPH2gJhC/j39jvsthM1dL8/oi7bhCKVMaptiFppggb4GrxT9neJ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6fMaLW0MXSfQ3liYywT1Y19e4yZ5iVQXRxl7I0+LFtCVMGf3X
	B/tP78GKqdRXO03otywc7C80gxlatuzJq9420NZZghvthvdUrJ2fE20+
X-Gm-Gg: AZFdTZfQgQdzbUSulP21RioQ11hM6ogFGXSuWVh9TmyEAGJS+K3aU2QRtA/dt7m+63e
	AwiUsUGKQRfseHeXZaWO60z94pCIrb6b/EmnjxTXCcF1uSCqZzIGWuBXHQsefRa12jVNu2F+1qp
	AV3Ne01Q/N994OPQYjCxO3+9bEyT680Nl7laCh5xUjCH4AI8cLHqzVgJTrBr9DyuVLNpAzQm5Eh
	7kzCQ/hsz4JwfChxZ4jrmKWZxAxRXJthy4B8bKl7Yh9FyvjaXu4q/L4hnqZg2bAwDFeHwjOxdOn
	nN/qnRJ+nR5n0APZNCkycddWtsu6tOYhEcc+EOIU17RZQsvhuMsbbQunwrngqgT8yK0GcrXww7u
	s0CcJnoWVnBXRgcyH4/CusueS/Kw0cjABLYfGq4LyleaFeOlCym7ODLVUmnUCsw490/Ii7F2Dh6
	guZWp57gmmIM+d+7TN2s4Zm4b+v8MxL+ELysAcV7bxEwbaGv1pmZs5Z98WHXTFvtVJm7g5UAN6p
	ZJiEw9HcaXbyFY6rCQMtIx1QtuJ+eodTWRETiO1iE3HljB3HsOv22XTYNUTJcnZrwjk4dRoF/5Z
	4nE/c623sxDZNS0xFXJvphoYyyoThgI27M8HNQ9B
X-Received: by 2002:a17:902:d490:b0:2f1:5c05:f967 with SMTP id d9443c01a7336-2f51f2d2961mr8084355ad.54.1797382663935;
        Tue, 15 Dec 2026 16:57:43 -0800 (PST)
Received: from fedora ([203.211.104.27])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f511ee0c82sm26673365ad.45.2026.12.15.16.57.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:57:43 -0800 (PST)
From: Adam Reeve <adreeve@gmail.com>
To: zijun.hu@oss.qualcomm.com
Cc: kessmeier@t-online.de,
	kiran.k@intel.com,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	luiz.dentz@gmail.com,
	luiz.von.dentz@intel.com,
	marcel@holtmann.org,
	marton@martontoth.dev,
	regressions@lists.linux.dev,
	stable@vger.kernel.org,
	thomas.zeitlhofer+lkml@ze-it.at,
	zijun_hu@icloud.com
Subject: Re: [PATCH v2 2/2] Bluetooth: btusb: Fix broken HFP over HCI data path for Intel controllers
Date: Wed, 16 Dec 2026 13:57:17 +1300
Message-ID: <20261216005717.114512-1-adreeve@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213-fix_hfp-v2-2-2c796cdbe391@oss.qualcomm.com>
References: <20261213-fix_hfp-v2-2-2c796cdbe391@oss.qualcomm.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Zijun,

On Sun, 13 Dec 2026, Zijun Hu wrote:
> Broken HFP over HCI data path is reported for the Intel btusb
> controllers with the VID:PID below:
>
>   8087:0aa7
>   8087:0a2b

Could you please also set BTUSB_BROKEN_HCI_TU_SIZE for 8087:0a2a
(Intel Wireless 7265)? I see the same regression with this controller.

My headphones are Sony WH-1000XM5, and I have the same firmware as
Marton's 8087:0aa7:

  hci0: Legacy ROM 2.x revision 5.0 build 25 week 20 2015
  hci0: Intel Bluetooth firmware file: intel/ibt-hw-37.8.10-fw-22.50.19.14.f.bseq

With kernel 7.3.6 the controller accepts the Enhanced Setup Synchronous
Connection request with Input and Output Transport Unit Size set to 1.
With kernels 7.3.7 and 7.3.8 I see an "Invalid HCI Command Parameters"
error.

There are more details, including btmon traces, in this bug report:
https://bugzilla.redhat.com/show_bug.cgi?id=2596766

Thanks,
Adam Reeve
