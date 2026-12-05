Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442796;
	b=1lyVRg7PDQyHhZepVVOmpI0w99Vzn7JX3S03vlZGXMwJ+pxa/Rfkx6590CFO7/BlcaxB
	 TepAag6+xNIivFElA9GGodZsjMELwIU2aZMQ93/xifN/4xOa7gbTP5FCzkBPvFg4CC3ZH
	 4QP5vHq8KS6eHvGNfflZtvSuozu1eW7i03/1MMyqAHZdf+w3UVjV1jXoqNsI/Y1zpoB/z
	 bk2ggaisJdiVixukuL2u6Bj5LkXWP0aYdOiq+7udFekgMT+M5B1yjF5lkHnJhrBfvDMoZ
	 ftghnDxZzZB/rQWC+PZ2Ysp6OIPn8k9KQ4DAEQZ92ScNaUmx1YI5W2QIqMD5+7ObLlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=dILOBIZLF7mJeYTO5Hq5hZAFKrniZjhJFzdMPAFGt9o=;
	b=mm2sLQ6d0VvBreeSDQ7g6Q9yB1HFQJcbcraRILK7brp7yvaEBjpAxBPR3ZlfQxmJH5wi
	 2EpbufDcWzYIQ5VC/Qy1jI14fS762sytk7wv+Cwu/Xv/SzNpo5gErW0TpLc/5XSuQmNyG
	 uxCVDj+KA4FC64ncaCEIxlHSid4vup7ShQ2jf0nDgKGgbyYcQMM1ogFplIaBozXDZ+Kdb
	 aX4L59+8o6TRv5iJwLl0Z88BhSdLadRpPt2PGui8W+dKLLGrBcunTT2vGlnSdP9ORBjaJ
	 UzP1+vnk11zcFjToZvWtUzgSIK1fp67N0rcEdizp5CWicmNxi3kkhUH/qrQ554zm9Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wbrbUWIO;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7AFB606A322
	for <linux-bluetooth@vger.kernel.org>; Sat,  5 Dec 2026 03:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7AFB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wbrbUWIO
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-57e47de950fso1003727b6e.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 19:53:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796442794; x=1797047594; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dILOBIZLF7mJeYTO5Hq5hZAFKrniZjhJFzdMPAFGt9o=;
        b=wbrbUWIOePP5MIFoTt84TRWtaO1xOlwcZUryQULj4WvXZqDonMI4Ks8J0rlJ75wqJu
         7THrsfI3b90pChUKZj6TDPkdXiY7/4SSv/NDXneBQJCQaulxPPY4v9Caidh1+ihxsZA1
         9W/O90HaJAImcN+a3ll8WSPtYAkBzB3Y4DruTVlUb5asV0mrbT+DdEUavssrJeg8LnQT
         DoWOpRBddpRxEsY1/WJ0gkFM2twBV/XtiSVirp2Z6E5XPECgNZVN3GPvtsy5CNl6rjGk
         QftIfTmEdWmuLTXVHjkNyQjVlHkfD+GXpxO66HYJJiNKhk4/al91qHUWlL9kWpkdSWW7
         ZLog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442794; x=1797047594;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dILOBIZLF7mJeYTO5Hq5hZAFKrniZjhJFzdMPAFGt9o=;
        b=lKS213cYRuvPcZx1dJlvpOr5z91Tag2IyEf88zNScS436/Z8lEhu2oNd3kn0w0HlWu
         pTIFzV9SwWfq1m0zXjTnbjp9wmdvXhh7oUfaUqp+w9CGIMWe+DPlmmyMiP7C1iQwiJGH
         /Ds51qJSQioTgxMikC889EGV7Ykv2M7jfblaZZwz9QE8TQHaPHhDzl6/rVY3IPlAiJvt
         QVs8D1vr6IMZPsQmGAEVoRYbEmlKnsLVmKee3m9QSYO6g8Q2pUjN6EITMIqFsrpk/EGr
         ScmTC12HJCFfU0LWyqq9Lnduz0k1YtOwm2GPgh2KIQUsQSyoEfk+UhHz1A2xPpSSGrds
         Nk9Q==
X-Gm-Message-State: APuU4Z/j5wSLKZgSdtu92Q0fjj0JtST1FpjX9MgNElZCAJ2N1yzb/gR0
	I9Fw9adIXE9Hr8MlAMnX93DQ4eTNBKR58V0qcLkzo1w2dXTKs79/ns0nciTu1A==
X-Gm-Gg: AZFdTZeZsfCSfqiByIoAuMgLOQTUYJpIzuoRn0+Jhupdzs19MXOBTojP64toCWxpl3N
	kDQvsJ+iWnFAQsc//8Inz8DPJI5L1q7ZoSb+s+lP/VK1Gph08BDuYJw82ue0L1P5oJYbf+WgQps
	LdAiTazb+eefkF7sUHaj6O1Lnv4jB1O0CqunDyFutfeKQr7TtJwIW+U/ZWJXwTlBWcecRdIvAyf
	FnaV4uoeAinAU1oL8TSIyOw30Jav3/yQHTSzdBJwo8RTzXctj43lV62751KSG9pBNeAMzcZVlhg
	4pPYVcfDMoQyCTEvEh46fsB8MbI95qFAh7T4kGpeRkfi3kdLLxEukzYk/XWNnPWGUjpsl9nlobb
	Z+PEPS2AGGQlq3HKcEh3bk719qQ8nn52xTTjyEOkRYHflBAO79cWZvcP4i4Gn1jVMrp0w7wEYr3
	MWtRtVaxugqDTmwV3/c2CpjpkdGTg8/NbBnTC3JHqAzIvKG7XbZvCk2CNyYGz9KurY6fCXxSu+q
	KhdLedniC3m3WMHRF56SP/n4u8tIfSSRysaIuMPgaHWHHArP2nnw68fiiUjqso9
X-Received: by 2002:a05:6808:10cc:b0:568:e61:dd02 with SMTP id 5614622812f47-57f208207ccmr4242881b6e.43.1796442794566;
        Fri, 04 Dec 2026 19:53:14 -0800 (PST)
Received: from [172.17.0.2] ([64.236.133.202])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f664f91sm3057608b6e.5.2026.12.04.19.53.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:53:14 -0800 (PST)
Message-ID: <6b138aaa.78f81aa7.278944.d9d3@mx.google.com>
Date: Fri, 04 Dec 2026 19:53:14 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8047915012788870793=="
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
To: linux-bluetooth@vger.kernel.org, xiaqinghuan@mail.ustc.edu.cn
Subject: RE: Bluetooth: qca: add WCN7861 support
In-Reply-To: <20261205015945.1695359-2-xiaqinghuan@mail.ustc.edu.cn>
References: <20261205015945.1695359-2-xiaqinghuan@mail.ustc.edu.cn>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8047915012788870793==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1232591/

---Test result---

Test Summary:
CheckPatch                    FAIL      1.44 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       FAIL      0.58 seconds
SubjectPrefix                 PASS      0.19 seconds
BuildKernel                   PASS      30.79 seconds
CheckAllWarning               PASS      35.49 seconds
CheckSparse                   PASS      37.55 seconds
BuildKernel32                 PASS      31.43 seconds
CheckKernelLLVM               PASS      32.66 seconds
TestRunnerSetup               PASS      747.33 seconds
IncrementalBuild              PASS      30.84 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[1/2] dt-bindings: Bluetooth: add schema for Qualcomm WCN7861
WARNING: added, moved or deleted file(s), does MAINTAINERS need updating?
#116: 
new file mode 100644

total: 0 errors, 1 warnings, 83 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15056661.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[1/2] dt-bindings: Bluetooth: add schema for Qualcomm WCN7861

15: B1 Line exceeds max length (88>80): " create mode 100644 Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7861-bt.yaml"


https://github.com/bluez/bluetooth-next/pull/1292

---
Regards,
Linux Bluetooth


--===============8047915012788870793==--
