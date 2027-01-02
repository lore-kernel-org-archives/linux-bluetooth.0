Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798910009;
	b=GTXNGPvAfwTvZTqv+oGR1C0PeSW5phZ9DAqZ/mXuIalNAHR7jG932hw1uup2r85mahZv
	 kyVoCcKF+ezxAgp1BxBxJMy5sbaW8frsSp7F/tAp4xNGoQbmh6KSlh97i6l3lgVNaNTYR
	 Pm4+9XKuaXRiFCLJm8jscLG6hpA5oLSbEI0aI6nFfMgAF83R5fP9Hl8k3Gl4wkWc33QCW
	 7qElTsOgjjlnvfr1sb/1/N5JWeBPxUnoWV/YZ/9/z6Q5h8b/ttJ+rG2quCBNrKlCYup2y
	 ldokRj2hMgUg715ou23L9rX2LO0GiiX4FUfBVNvU+3wWumgL8YLVZp3p+/HZigoJ9bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798910009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=8swXqT4pgYoVIOvQva2GHv7s3ouiSe3LMycKXj5/6YQ=;
	b=tBwLioLviCibjX0KIYgxG3U2gLwYt/ZXmWZAdOOxKGvS9WGPKkOA7SZZipyJD5iAG3ph
	 rDeNreqVMdG3K19Uexjq2bIQ/vFnsb0//EUZjEiXH89y/R+TOtuJJ1FMP31ZykXUxGBDm
	 +W7x7DS2Aven/huLLEbOpYt68hS1Pax/ltkHQ4JmROSgEFGRy2Rp4Hif0cgfLu5M08md/
	 jv/mRUUHuF+7xIYcdtGi2ZoxwTLiwz4c11uz/DC6t2YOa/kU7CGpo999Ep5bRXbsNqzMy
	 MNm5LeR3c5upUEdlSVkzIOjASzoEe1F437kgwaEBHY+0mHEAQWfmOJsc6/kERxQnHoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q1OaCQLe;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96EC606A31F
	for <linux-bluetooth@vger.kernel.org>; Sat,  2 Jan 2027 17:13:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E96EC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q1OaCQLe
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33fb4680717so1186649eec.1
        for <linux-bluetooth@vger.kernel.org>; Sat, 02 Jan 2027 09:13:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798910008; x=1799514808; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8swXqT4pgYoVIOvQva2GHv7s3ouiSe3LMycKXj5/6YQ=;
        b=Q1OaCQLegr62Pk+zNWEDwH98HBwaINflg2SfR+7WoG7tlyMaUqdztgOY8JqdMwYD6g
         Ux7S2Ka3ZVHw2L8/jWwTZY9WVOmGaDNwZKuOroVHn7w6dC2GDwHZ9eX061cp4V3rxeC/
         aYbaE7Pq38qavCbVgL5hazhcZcq/1B9hRlO79/+6PBgnn1ex6/HyqlQzNmWInK1M9EUV
         ROq186pfETUXH00ilt1hAAzxMfzwx+RZ4Se+wrg2Gvg7HJ0cdzvXUMC2sqmiSz0vI596
         MzSlBWuNk4rq+59G5aBAKRGrr2AJmKwmqPgqh66kGg/DZrJ0ooJpf7sfXK9rgNRPPgRr
         3+vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798910008; x=1799514808;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8swXqT4pgYoVIOvQva2GHv7s3ouiSe3LMycKXj5/6YQ=;
        b=nD189T2ZQTqrU600tw5EZfiF42x+sN1fL81tX83OFX6Syco14q8cWfnudlhrITt7/Y
         +qU4eA/HGMoUc4qnbutot55P5ulTKhWWaNMMgGe6k5DN9FebUFBHNAzmoEv44OI5YfSG
         1lGSnICuTolaAdceFHlhWfl9aC8264Vhoofi8ZdDbe9MIZpnrLsbWLQbWbXsiZ3g+7TP
         qSBzvsMDiGjSzfilGlHWJuFwDT+Di8mDGe7VYL8JWOrXdsgVfvtafV0q+V9zRh8Cg0BG
         xlGz3XQkQW0uLryuByqaVaXkal1pCu6r0d+VAm9fN1G8n5DV1WFB/PY7ygWl9E/VCOlO
         C+Ag==
X-Gm-Message-State: AB4q+uH4tAXskqrETTsxKWiN2+36wToDP0dGv95wKUiprBSZ/SkZIlI3
	NPQN28VvvsJaJ7iTfuGtQ8UCYTyujejtIwPPwQm0njsLIhV7Giz/cUcZjqFvn2Y2
X-Gm-Gg: AZFdTZcaB5tHC3ZteNO9hTFA1WxNICXPN3stee9XyLmylCb0yfdkGd8XW+k4nWo6r2+
	ASlG/+FsUMhgUEBDAWjyl7RBLuzZbQyF/M0ASTav4v/jya7dyQKuGJEWrRdq4ZAgpTh1Y1Fl12g
	xPypaXQhF5uyDR/K6Cp8OBSkHDZrOJaSSl/bS2Sq92cPLx2xJdDRHMCwxKsUp8U8EfXqlRi0y4z
	mtzCmWjWFVL7V97f9CYeYLHUQ9u2omwdb/JgFupZ5/rxCkRRbH4BaCNyLvWP6ORSATH+qEchOMB
	J27FA/yrfonqy6MmGXKQ+69JZwPU8uMsRa9Z64phdy9Sqry8DoMRqHLdJZ6Fs10XFWSb/rgeA6g
	zkwTQGQBCNRskRZdKCL8QEV9eh6b9WffafODWJ13UUEF05n6Tb186jE5UmbW7zP3DtQpQ1QuZRl
	Fd1yImfZ4jrEl6s2sEedWFwMs3Zct/t9HpniQCIfqnKuiwKOC0/sb+BG6zgscFsT6SR9OwSEJEu
	nfywsk889enD1Y5v07Aft/wviuj0kPfu0lHksoPXK3bVBo07iwdb0YbkwXpkk3J6Nd+HTwtJgx9
	jXAZWCI=
X-Received: by 2002:a05:7300:d505:b0:38a:45de:f6d6 with SMTP id 5a478bee46e88-38b279671a5mr49517240eec.19.1798910007854;
        Sat, 02 Jan 2027 09:13:27 -0800 (PST)
Received: from [172.17.0.2] ([20.14.76.136])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm90149068eec.20.2027.01.02.09.13.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 09:13:27 -0800 (PST)
Message-ID: <6b393037.a3ee3146.177457.b1b1@mx.google.com>
Date: Sat, 02 Jan 2027 09:13:27 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5743154903186260012=="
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
To: linux-bluetooth@vger.kernel.org, killallthehumans@gmail.com
Subject: RE: [v2] Bluetooth: hci_core: Fix false LE tx timeout with shared buffers
In-Reply-To: <20270102131351.2256506-1-killallthehumans@gmail.com>
References: <20270102131351.2256506-1-killallthehumans@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5743154903186260012==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1258981/

---Test result---

Test Summary:
CheckPatch                    PASS      0.57 seconds
VerifyFixes                   PASS      0.08 seconds
VerifySignedoff               PASS      0.08 seconds
GitLint                       PASS      0.24 seconds
SubjectPrefix                 PASS      0.08 seconds
BuildKernel                   PASS      30.04 seconds
CheckAllWarning               PASS      34.18 seconds
CheckSparse                   PASS      35.91 seconds
BuildKernel32                 PASS      29.55 seconds
CheckKernelLLVM               PASS      30.28 seconds
TestRunnerSetup               PASS      702.36 seconds
TestRunner_l2cap-tester       PASS      15.40 seconds
TestRunner_iso-tester         PASS      12.91 seconds
TestRunner_bnep-tester        PASS      2.98 seconds
TestRunner_mgmt-tester        PASS      88.52 seconds
TestRunner_rfcomm-tester      PASS      4.37 seconds
TestRunner_sco-tester         PASS      5.44 seconds
TestRunner_ioctl-tester       PASS      4.51 seconds
TestRunner_mesh-tester        PASS      4.33 seconds
TestRunner_smp-tester         PASS      4.17 seconds
TestRunner_userchan-tester    PASS      3.07 seconds
TestRunner_6lowpan-tester     PASS      4.27 seconds
IncrementalBuild              PASS      28.07 seconds



https://github.com/bluez/bluetooth-next/pull/1494

---
Regards,
Linux Bluetooth


--===============5743154903186260012==--
