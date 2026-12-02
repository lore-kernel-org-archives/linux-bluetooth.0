Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180596;
	b=ECuqRRW2GnjTAdZ6bOC33OBmyNviNG/yBVKIYl8wPUekE3Qt70S/6yNeeD+kiOdSKSOm
	 o3x8cJcesRNazAlp4ChaUJ2edmNjlEzrpjvpOPVuhBaZaNF/tfsrWuiUymKhK/XKWtKPx
	 jjlhUgzf886QgL9PqdbQdhe5apd+RjiDKKncU/MUzYKv6HpbMl0lfPbVmxKpleiv3g3kc
	 UyfGs7T60V/bgf/podIm2UmtLtlVlufqCkOl/l2nMhKTF+XGM565Fq140BVG+9CcIuO83
	 X/xTBXmk7adprvbn+Bha4YHqBD1dNVZHbe0CZ9G8KHWwLWr7QREboESHxTfulkj1Zgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=WykdB2ck3kxO+IAI9FWC5gWP5GzsaUleWA6WOFSx4mM=;
	b=ACHBq4Og/5n6N/GMj6AF2RE03XhNALIrqr2WtZjZhoiQopLN70w9G+vrzwmVI5iCCnIA
	 4jlx+MZEsq8l4D30uIbc6/8QFk0Gt9Ti/42pHzaRXB64hJNaBq3iutLnWmfWvFxMTlEsA
	 0weODy8C70XSywh7VIj8hS0VTqvv48WNozwV4GZQCjyau5IRGMyxXwm8DzGxHxKH9Egkm
	 h4zvssnghdEQo+nrsqfpffOiE2iVpRZeEE4K/fFIWRs+2JtVIQLMT1D01ztagAEQC0VM2
	 cU19Qot6YCZTPMYG5pO8/jMZiUzAzdQtihRdjzCDMwA2rKTYS35WcyyAnVjnG3vlA9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cImZqiyk;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4212D606A323
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 03:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4212D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cImZqiyk
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55c35262674so91420931cf.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 19:03:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796180595; x=1796785395; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WykdB2ck3kxO+IAI9FWC5gWP5GzsaUleWA6WOFSx4mM=;
        b=cImZqiykM38sw4Zs3dWvMqZDu7bQYmXyt2MVUCHzj9BzuHp50ejO0F0EGnFHRB+j72
         cmlZsGbWgBjOWAzGhpwMXbr6ofE7bPlZMEMrDe2e+LGlymZocNHyujLdUPBNT8wbPkAk
         3QzRiIjT3BsUUV5NjovDBwBSvRvy03CFk2YrfaV4SBIgYP+NJQAddwR34IN4sAfXO88f
         1eE4MKfCkw9YcqqUB7I8Z+J6gxbnMqZOoQtr116CrBPNr4FsKuVnmsV/yIKitIx5Sy/x
         QpQqQeK0LMoZ5AAB7Pam6Ut7p06Kct2iOha5iSxFZJerRc6NmcOHTgmKluoVV7UBviEx
         8TsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796180595; x=1796785395;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WykdB2ck3kxO+IAI9FWC5gWP5GzsaUleWA6WOFSx4mM=;
        b=XiTt0WIwDkeOt63HO4hjkIpSDVvhhupQMHsDnyXd2FrxR9odyOj/8tCzZNPQthPUu1
         AZ7/WBF8JG2qHVlBJqL5JNPCb5bCSv9MxGsV+RDLss1PMMDCdMD4QpjhuZgrnHXajXHC
         XgeuVbJan0yaSx86TIeQ5A7KZkU9/Zp2+/RZtaax4bx7BPvMygKEcPDYp3NzU9NvdzWY
         vIXViTp/Q51XiL7kSxkrx3VlH9reA6/JGZZtzVBxNlzZhox0dFlZaQ8K+Z6wktlvHiLn
         NkMg1WaZPEulvSm/rDdnYMNpNHeDV7AHKB7SoViX0DzaceuoqWT+SDzBP+5g98Rb8lS7
         tAuw==
X-Gm-Message-State: APuU4Z9md4+VqYvlto2yUZBoS/vEwnBcZkhEvdXi/BcQOPUZsyO8AQqp
	i+gVTpllfF8Ng45QzkgGCosaFdZgQNHX+zLQPmQvihFWmjlYw6dK7TZlXWpf8OYy
X-Gm-Gg: AZFdTZfwKgzhY1NI4Yt9UPFyQPdRvR9bG3t3XBDEuCninDsGZqZSoYj6OE9dFHB+KIc
	1vzE2t8JVljCa8Nvyw427YwEAKp66ekF2STE9xjT37Hk8KjHHhrIcyv9SJ1TfFswMvRD0dzq/Xa
	SAiXaDaIQBI3EYoNOu+HAIwH6PctZZjiXR6heiYJfub79RkT9Uox/xdHmGC4NRI+U8d5x8GFSCJ
	zAApzR0z2NKEYg7hsqTjkbBYp65Gr+CnAnyZwr313eC8VZBEtS/26TJyOpfVXQJdXStO2d0mr/q
	3hkhRqXQ3xkem5K5ZTHikeaBZgZCk4kiPr508b8qlNBhL1Hd7+zXZE/uVcNXrwenlRwC2D2yd1M
	QUWER4ucJfeikH1MHXuWCEL8z44CAwNcIKwJUByJhBf1KL14hDLdqMd58lFfSFpuzcGpZb0VSA1
	mnTFE33U+08RoCsuzGRuZqH28Iz9f8m5af6faDC7j6OkV3CxpNCupWj+Yha2A2QcHVBoOsuRk9k
	N6rghvjtY0uMhecmeyUm0NKz91T5eZ8P0ZZnfNIekQ3xditK4GlHQwOrIz0KA==
X-Received: by 2002:a05:622a:2447:b0:535:ed1:cdbb with SMTP id d75a77b69052e-55d7688e8cbmr717647601cf.1.1796180595183;
        Tue, 01 Dec 2026 19:03:15 -0800 (PST)
Received: from [172.17.0.2] ([20.109.79.57])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7884d01csm325210151cf.21.2026.12.01.19.03.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:03:14 -0800 (PST)
Message-ID: <6b0f8a72.b96af62d.34953c.26f0@mx.google.com>
Date: Tue, 01 Dec 2026 19:03:14 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4419805739680982034=="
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
To: linux-bluetooth@vger.kernel.org, zhouer@gmail.com
Subject: RE: [v2] Bluetooth: hci_conn: Don't leak hci_conn when dequeuing its create command
In-Reply-To: <20261201065927.1189739-1-zhouer@gmail.com>
References: <20261201065927.1189739-1-zhouer@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4419805739680982034==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1227709/

---Test result---

Test Summary:
CheckPatch                    PASS      0.88 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       PASS      0.31 seconds
SubjectPrefix                 PASS      0.12 seconds
BuildKernel                   PASS      23.33 seconds
CheckAllWarning               PASS      26.57 seconds
CheckSparse                   PASS      29.16 seconds
BuildKernel32                 PASS      23.54 seconds
CheckKernelLLVM               PASS      24.57 seconds
TestRunnerSetup               PASS      557.62 seconds
TestRunner_l2cap-tester       FAIL      15.15 seconds
TestRunner_iso-tester         PASS      11.47 seconds
TestRunner_bnep-tester        PASS      2.92 seconds
TestRunner_mgmt-tester        PASS      84.79 seconds
TestRunner_rfcomm-tester      PASS      4.12 seconds
TestRunner_sco-tester         PASS      5.24 seconds
TestRunner_ioctl-tester       PASS      4.30 seconds
TestRunner_mesh-tester        PASS      4.15 seconds
TestRunner_smp-tester         PASS      4.02 seconds
TestRunner_userchan-tester    PASS      2.95 seconds
TestRunner_6lowpan-tester     PASS      4.13 seconds
IncrementalBuild              PASS      23.33 seconds

Details
##############################
Test: TestRunner_l2cap-tester - FAIL
Desc: Run l2cap-tester with test-runner
Output:
Total: 144, Passed: 143 (99.3%), Failed: 1, Not Run: 0

Failed Test Cases
L2CAP BR/EDR Client SSP - Success 2                  Failed       0.017 seconds


https://github.com/bluez/bluetooth-next/pull/1268

---
Regards,
Linux Bluetooth


--===============4419805739680982034==--
