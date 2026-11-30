Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056402;
	b=EPeV+DRFrA8lFpVWAd+x32yXN+ewrKYjMT+/oRWjKLqheFPLh8Cs7Yws0qp1W/63QK+F
	 TXIXy7fcLDMqeApbaKAmdBQDZ2LKbSSM3BGoGPbSvSwvag4GVV+v6w4APTps5lxis0/Ca
	 rDhCB1fWziqzwCzUTBEGCpOi3Tf1YpWqUfS63WTnp0GPzr5rLx0wR87xC8bCSdxBOhUxu
	 89A3rb5JYhzKmAj6mPTRYkTgucAWfsFP0W2feqmy2aXY5cmt2RRCrdGwmBNZJRqfM+ibf
	 pBRkl6QfxoCinYghmtiYT0+YmeUajPb/2n6ktuTRXSh7DttOH0Y0n0NFVJTY8ii6V7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=7scZ4ViVHlHsIaAHHtB0Ziw7QqDBx63faXuDxHZA/6U=;
	b=sSnkci5t6hH3PQKz6OCz2DVIoSDDLhPB57tgH4TfNx8miIHCRjkX0J9MRZyogspX16sK
	 iqo6w4292Ygg3Ft2cAzAv1IeLMeGp8ltGx4V42FK4MU3wudadGbcOtMcIOa4Viii7fx8z
	 x7pw/YjuwysrqHjfXnpWkIdGXtpjNVOE5Rk+raXZEIsAqFHdFiKIFP67ylr4+S01Yvasn
	 Rhoq83PtVCenZuLAK90k0QZOaQwb7j37anWN9tMPjPEqixvkY9JPIJtRUFYFLxT3ADznK
	 z05yE1/IJUl/FIJkL51g/D0SfBC4l87TGz6NlEd6nEsaSVc1496UzdtGEI5kUl/tvew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z3oyI0Wy;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF9C4606A31C
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 16:33:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF9C4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z3oyI0Wy
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3150967c88.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 08:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056401; x=1796661201; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7scZ4ViVHlHsIaAHHtB0Ziw7QqDBx63faXuDxHZA/6U=;
        b=Z3oyI0WyujB0TNXR7i/hm+MxsV7ZLTIKj/E16xmwssMNZhAkyWHLikqNH+9u7u/F3i
         zYEFsBDnTxiEsnlN15irFudv//GcK0QebSvhlKRYD/Kh9GfYEVXmeqlWswfO1hkwvjff
         FHA7/lceS9SdSQ3PMmszoHQKeSTyuCvjCfFIlb0c4NK3QMXQIm/HsPiMQrvQxM8/ANE/
         b2WyQglkwgwT71r+99SsuaMfvnK5uFYQ19RZN3oiXY/paT072x9v1VCnKIhpTWZjJroz
         upPwmjAV2Yg0FCZuI2cBYr2wC+H8/3HOX+OU90634o6YGVYZWrZoqIQRNycdyqfHWgNu
         5IIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056401; x=1796661201;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7scZ4ViVHlHsIaAHHtB0Ziw7QqDBx63faXuDxHZA/6U=;
        b=MVdTqFJYwqfYT0hzJCsDQKKdpAlv7zbxq+NbcrN85pDwVFEdHUkDhZFyHSzUOAXKrk
         pe8wUcP6X4iiJ/7HQlDpjPJWJTY705Vmeb9zshGTBHcD//KyPBvW0grN0j60Oh8KNekA
         Lce+Y4peEgJ3j8D63Pk02CQmVPwFV128jK4Q+HELZzhbk+FDXkmmK7lPjfLj0j15KtlP
         xj53Fgmtu4noLJY4GPJOMgLZNV4Jm41X6BJ+C0oUBUbxA1sI67eOm5CuquRlr22WVILh
         J6yi4VENGz5jgnofwd/8pK7aZbVERDnRGPN+10vH4sYDxr0/mnK1IC8p08G2Eu1unMEC
         AAcQ==
X-Gm-Message-State: APuU4Z8BHRmB6iBWo8yaEP0E0vYEfgx60Yq8jR/Xp9U0X+QArGzbQT31
	6pqHjYw61NiKPZxsy2/5ZCy5tQ8Glyu62WjKwIyRF7SgC1mB+fEvB+0HaR2ZpA==
X-Gm-Gg: AZFdTZcce63TCjrro8sLZPYCx9J422+5t80Ljh6TxvC3ERzH+HNlvJ2KErr0HzBx6mZ
	YPWLQsalux1H6f1wBo/mLPpwbpl+ZThGiK+jYnqJRt+5aMHdmJGj1TS4KyStNgPYRvdPnKAALVe
	GzwSptwISKWhsqyZ0pks+b03ZqaU+8FsLPoC7hodmBONlJcPiB/t4KpmiaSZ5eAVBY1cTXdN+D7
	m/lBJopqfNYlZlQ0Q+rVCfCJcIF/VEwl3sFc8GG4jJVd4jlJTJYb6FcVEP3EAo/iSaSr86pb/Nj
	9hsa85w1a+WS2RvWn+Zy841Gw/4zaEdTIkeC9gCgEKedZNAYcBetbHlS37SK5nY5WejTxCZX8sK
	RqPb4QpKrmQmarTe/AVHq968Iysa/lzRoXVXFtWhywqON7b0aVaZGZ58ZsEuwTF2GBpJ01EqS2K
	83wHvno524vjiDye4YA8QUJ1HXiPRLbWoM7TTXPzOMA8XiGFyDFoltvrD+j0BHeNDs9jxqsQkMR
	9iIrRGd7srK+3E/k/tdxK8xMlNMFyQ6mnRokZKFlb+Rc3wlvJupEOlo48kWxw==
X-Received: by 2002:a05:7301:6408:b0:36a:270:ce76 with SMTP id 5a478bee46e88-38570f2b27dmr34100915eec.33.1796056400758;
        Mon, 30 Nov 2026 08:33:20 -0800 (PST)
Received: from [172.17.0.2] ([134.33.79.168])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm106428666eec.6.2026.11.30.08.33.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:33:20 -0800 (PST)
Message-ID: <6b0da550.18b9987f.3871c4.950b@mx.google.com>
Date: Mon, 30 Nov 2026 08:33:20 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5278940176677250124=="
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
To: linux-bluetooth@vger.kernel.org, loreferro01@gmail.com
Subject: RE: Bluetooth: RFCOMM: Serialize tty unparenting with hci_conn_del_sysfs()
In-Reply-To: <20261130103529.65147-1-loreferro01@gmail.com>
References: <20261130103529.65147-1-loreferro01@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5278940176677250124==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1226607/

---Test result---

Test Summary:
CheckPatch                    PASS      0.61 seconds
VerifyFixes                   PASS      0.08 seconds
VerifySignedoff               PASS      0.08 seconds
GitLint                       PASS      0.24 seconds
SubjectPrefix                 PASS      0.07 seconds
BuildKernel                   PASS      29.47 seconds
CheckAllWarning               PASS      32.80 seconds
CheckSparse                   PASS      35.03 seconds
BuildKernel32                 PASS      29.11 seconds
CheckKernelLLVM               FAIL      30.47 seconds
TestRunnerSetup               PASS      685.35 seconds
TestRunner_rfcomm-tester      PASS      5.30 seconds
IncrementalBuild              PASS      27.63 seconds

Details
##############################
Test: CheckKernelLLVM - FAIL
Desc: Build kernel with LLVM + context analysis
Output:

net/bluetooth/rfcomm/tty.c:99:6: error: mutex 'hci_get_route(dev->dst, dev->src, 0).lock' is not held on every path through here [-Werror,-Wthread-safety-analysis]
   99 |         if (tty_dev->parent)
      |             ^
net/bluetooth/rfcomm/tty.c:97:3: note: mutex acquired here
   97 |                 hci_dev_lock(hdev);
      |                 ^
./include/net/bluetooth/hci_core.h:1823:26: note: expanded from macro 'hci_dev_lock'
 1823 | #define hci_dev_lock(d)         mutex_lock(&d->lock)
      |                                 ^
net/bluetooth/rfcomm/tty.c:103:3: error: releasing mutex 'hci_get_route(dev->dst, dev->src, 0).lock' that was not held [-Werror,-Wthread-safety-analysis]
  103 |                 hci_dev_unlock(hdev);
      |                 ^
./include/net/bluetooth/hci_core.h:1824:27: note: expanded from macro 'hci_dev_unlock'
 1824 | #define hci_dev_unlock(d)       mutex_unlock(&d->lock)
      |                                 ^
2 errors generated.
make[5]: *** [scripts/Makefile.build:290: net/bluetooth/rfcomm/tty.o] Error 1
make[4]: *** [scripts/Makefile.build:572: net/bluetooth/rfcomm] Error 2
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [scripts/Makefile.build:572: net/bluetooth] Error 2
make[2]: *** [scripts/Makefile.build:572: net] Error 2
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [/home/runner/work/bluetooth-next/bluetooth-next/src/src/Makefile:2243: .] Error 2
make: *** [Makefile:248: __sub-make] Error 2


https://github.com/bluez/bluetooth-next/pull/1254

---
Regards,
Linux Bluetooth


--===============5278940176677250124==--
