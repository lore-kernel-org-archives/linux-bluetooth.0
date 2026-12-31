Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798719740;
	b=eXPh9zLnhoa3CFZttrVo+PghNGzw0XEG2/4KFLqxgpOoyJ2kUYy33fgzWk4NKwZFYkNU
	 srCYw5ZdpJhjtGinF7DW9j8Sxr5ohW4r6K8eSFaYPdL2QdQNYc/AWTBD/ECvh77Lwwz46
	 b4fndE1mZPfWPaGDBSLO8zhkMEFHGL4NUbudNDae5zCUe5/GHg7Rjxf/dVKkyONUc0kBx
	 RdPOV8SUxX/+alF2/uZF3WS2C325+1PnuIzQwRDQaO/yDB5fwARmDUNLqJrFbFYVfaDp7
	 t+tazhl1bNa6XTU5xS0WTvs5Le7ptQhSgk//5R4fg59qDq2xpHB2peVylYIxoFzkLDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798719740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=MzrbroViCFyBb3QFI/Nq2dSzorHCYM6XgWsQ8TmpPoY=;
	b=PxRcr4vMg7D8phcskLFcIqX83fNFAbfLAkAvCG4xYYQz+qqw8aJWuSazpMFwgWEvyF6E
	 032U/Y4lZqRg0EsjPfY5tpSLIRgIMrmvFxCbL45IEfNWEJTNAf695pUZDVuX0Ywek0R5t
	 nN2hPbZ3hiKhdeHBBdO9VHSXYAVZvHg7aZrT3ym6+9qVI4EY8Wpu1nCYlxYeQAHVTD6h7
	 ejKUL1e5qborhhvsu1rP40pOWuQMgrUxy8BndsmU3zreG4EiYOpjcUe7ytfaPwcax8Z+E
	 GSmqX6yWi4n/+jX+rEbJxlOv5C1f1mIrbTyBtjhEuP1WI4bZ/VS4TcqRBEoMpblUnwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0pyowGij;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C222B606A683
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 12:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C222B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0pyowGij
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9264e81898bso94966166d6.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 04:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798719739; x=1799324539; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MzrbroViCFyBb3QFI/Nq2dSzorHCYM6XgWsQ8TmpPoY=;
        b=0pyowGijhhhQvDaBFVPnBPZXw6aPp7A+iKfqKCP9fsgyNpRhPtNhD31YTlA5zqtpIK
         tulaHJtRqDOpZP2EHeYYneNHVdwztBRJIZUNPjrHVwZ30vSrfIwAduJfuBJzdITehZz2
         xiIdKjAMaNVHbfu+XhgCIwf7q40IP5VSLkTUn+Tmsl7c/JBceDVUOL9zwAzxkT9z2hb+
         dZqYeCRqoBoXp4evLBMlLuYFxPa8FzFyWcBxqbd8YM3tiWTyyiKhwnTg50lHv7XjwSf0
         j0U2MYhuWIU7r2tpC+feqx4y6LcPsZxhZ97QrOmLMqhuHthru0Xt4/9wf4ZrzUQPlahB
         aJXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798719739; x=1799324539;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MzrbroViCFyBb3QFI/Nq2dSzorHCYM6XgWsQ8TmpPoY=;
        b=QlOgMtemiUeOOgVt6yAXf9XaiHTg0JXkrdXonzp/A9iqojGeD49Zp/6gmvRENsyrZQ
         PN5Yv9+P8BLEK7zrEGwQvOfdFt+vsEEzULtgb0U8LLjtZOgduQUgRc2RYoTB/ZQQGyuv
         fbNBCqT4qybCSy/YbPsVSjNqqizXQBqsTLcA+a218pnYpXMp3GPH8JPi/qK/dcP+uG9e
         2gtdYMkO+NRVzZr6S7bYche6hA2KFfh/rDiRd9ZbxidZDdtRITY0SSKeMqcQYKNfb6OU
         vOciBRqRBSIASEYWzlY1mqXnMzmI7AJ73IvEPib08Ee6RyUOJaGjIXOtGwKRywfn8xJr
         5mQg==
X-Gm-Message-State: AB4q+uEiXcGhhwQSYkr47g5Hs6H2iaR18PMpU3nK/yOOOsHeFO3nigIz
	RHC9BJ4cMrEKr+AkC5lNYPBSRZUYfbBZb5swbRrbmjOnqwy/cndqcZQbiMHdYJ9z
X-Gm-Gg: AZFdTZfu463uIy5MyAuOt0yUsmZDzlhyKNoXRCXwROVmmurhMcakTnSe6Wj5rmJBl12
	tPwZTB1eeh5LK190ZqCb8Jxmwtj6j+cJ3sK/BBayinmPQ6H5f2d2aTfOARNo2DKCHEHeBYQcvHA
	DT6gfa7GwhcolXNNV3jGBb4e7xrk5hDwogAgdzq4ABIeQw4HPS+bIE06oHcsKKawOhSIRqD1cdE
	HDkh5knvbLSnuSfcxOn5GmH90odyCK+qYAh9XQ5MqNXbjVMbQlOlS5Cko3yVkkVfmxfb+HEXFq5
	ffWLLtNLDDXtHcWivbZp3XOBhZGCvkVsnX3NBSWCG47gJ2rb+9ZEA8FsrEz0y3FFfTbCs7dYU4n
	KLw1cu8QLMRq/zNpAMxDMGOUn40cnT+9J2ey8EBRqlytu4JPnfuErt5LkoZk+1wgCyD5F4OrLLy
	5aYFIEw3NrkLWqqxlgI5jAL2B5pVU1vEzFXNsj3ILuwsM18fPGKDuWBO9VBSL0CmhE/ImYZpc9O
	rAkiTG90kXwIxdgZVhw7k2SRTL3d2btTP2p+o8h3EHh6AgMBGaHCkBtU9oyu1qXAHZ606Z75BPm
	VEUJEe4taw==
X-Received: by 2002:a05:6214:495:b0:926:8e43:1600 with SMTP id 6a1803df08f44-9268e431720mr174864296d6.35.1798719738745;
        Thu, 31 Dec 2026 04:22:18 -0800 (PST)
Received: from [172.17.0.2] ([68.154.108.249])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc58a6sm303390226d6.5.2026.12.31.04.22.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:22:18 -0800 (PST)
Message-ID: <6b3648fa.b0b4b201.102a9.4fa5@mx.google.com>
Date: Thu, 31 Dec 2026 04:22:18 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6993452029719502944=="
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
To: linux-bluetooth@vger.kernel.org, antioblivionis@gmail.com
Subject: RE: Bluetooth: defer hci_release_dev() from bt_host_release()
In-Reply-To: <20261231-fix-hci-release-dev-workqueue-v1-1-51dd21a30721@gmail.com>
References: <20261231-fix-hci-release-dev-workqueue-v1-1-51dd21a30721@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6993452029719502944==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1257705/

---Test result---

Test Summary:
CheckPatch                    PASS      0.90 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       PASS      0.30 seconds
SubjectPrefix                 PASS      0.11 seconds
BuildKernel                   PASS      19.26 seconds
CheckAllWarning               PASS      22.15 seconds
CheckSparse                   PASS      25.06 seconds
BuildKernel32                 PASS      19.42 seconds
CheckKernelLLVM               PASS      19.47 seconds
TestRunnerSetup               PASS      458.62 seconds
TestRunner_l2cap-tester       PASS      15.58 seconds
TestRunner_iso-tester         PASS      10.96 seconds
TestRunner_bnep-tester        PASS      2.86 seconds
TestRunner_mgmt-tester        PASS      83.83 seconds
TestRunner_rfcomm-tester      PASS      4.26 seconds
TestRunner_sco-tester         PASS      5.10 seconds
TestRunner_ioctl-tester       PASS      4.26 seconds
TestRunner_mesh-tester        PASS      4.14 seconds
TestRunner_smp-tester         PASS      4.01 seconds
TestRunner_userchan-tester    PASS      2.90 seconds
TestRunner_6lowpan-tester     PASS      4.04 seconds
IncrementalBuild              PASS      19.05 seconds



https://github.com/bluez/bluetooth-next/pull/1481

---
Regards,
Linux Bluetooth


--===============6993452029719502944==--
