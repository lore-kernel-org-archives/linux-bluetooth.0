Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798740036;
	b=O+S+xqAX2Rq54qnLUYkLZA1p/Zu2IR/2EHGsW2cAqJxIxTyPeMPizNieExwxfcA3T9ZC
	 +BPJqS9Kn3k/1auPuQRP/vrhs9T8ho/C5BcL7yKXkpEojKp3YmpXgaM5gAnengVvSSB7z
	 FyTXW4hqvmLRJ8dNWHKFCH95J5QRCXH8k0s1Q0Hhbc9jA4TJ5Gd9uS8kPo384G8bNdPfg
	 k4Q759/Z1bn+qMYSdobLcO9gG8j9E9xEFY7qsWPmDwOwG5oKDxOYhCUoVp4fXUFjb/WNo
	 hTs4zEaVk1z2CG77ExLV3vgGyQIWWZdaxmdUBcMgsHexhN+sh2Y7DnjSKjcDLP/i9ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798740036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=lA1ZZXoE2xHJ17kAs/Y+rx5hVz/FN+wMuynQrdJOprQ=;
	b=wKVUmW2ntSOtz7Xan5qWuXGHxNQNzMlF7968HARwBhaM6lVCqDRrOQCXiQGIedDtf12d
	 5rfX8jaTmsW+wXi/MXNJmsI+G2bZ7mRiXB0CsfDCE0AK+3mqXMzBh61bodo8bOMPFW0Dd
	 oLQBsE4t3eif9G5DfkEfAly0K41HSiHbnpuDXYoxe/Woro9b9wznyArnY3rkmbnKfKr8u
	 dt09jhljlR1C1lbqAjqDlokKTLY+G89bBVLNpfaSAr+0mdRTxaXPzeytuw1YgNWYj9y0S
	 FfRFbfW+gv35bhi2O7cj9Lnf7RnUUowz20SA2uFr93IbQwoFoK9Os8ULZ+aSccthpcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jF96NQ5t;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB10F606A31F
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 18:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB10F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jF96NQ5t
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33fb4680717so16950897eec.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 10:00:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798740035; x=1799344835; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lA1ZZXoE2xHJ17kAs/Y+rx5hVz/FN+wMuynQrdJOprQ=;
        b=jF96NQ5tzUPNgkGig9G7gKjohlfF6gnFIQpg5dy23CE7JImhIBVMNZHbzv7Y8fgTsE
         MSftLnkyP9dWbvgHEad+jUZ1xskPZDRMwfZsTAzUt1J3HsJVu1lutMDjk5bw3MzmlXq2
         skmB9/RAnGxxFuCp+XSr54ahkNBVdzqm1z1Hk/akwyGoFWkJpcgaV9QIQSKcdN05vjrr
         LW2xKumRuxbmAF5mhw+2P+Ya5aLA6tMzHMGjV2q+mjaRmDWnQf/UMgpYmAU+NLHzudaw
         ijwIo9pgDQX58GFMa/k4VtIAp/ARp2DzQvdNPIXPvSFJIpRDpTKMKgyHlkb3+EiLenZL
         feOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798740035; x=1799344835;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lA1ZZXoE2xHJ17kAs/Y+rx5hVz/FN+wMuynQrdJOprQ=;
        b=pPNlz40bZvgsYTYqE260SiRTRxvxB4oLUhV2JBqIdCw9WNyUgsz96APLuXlDKgeRlz
         /8q6ZOC/jTt2Hwq+pJAhpTSFLCLdgUR5Q7WMoFWvFNJI2Fp6UUd4v+PGAfNFT/iL/zMO
         I8P2tZ0lrOqmsYRcd/inoy1u1+gI4fHuC1I10jMdDId1vzmtH5b9/IjZ1tl6cgjKSoFW
         L2YIjV/aScWeLUiXKMxqUsPaOOw0Aq/iWyQVi8YEGSoF+rgGwIxOqJJFcNmtLUtpFOLj
         9uhjo4v7uvsy1u+4hGjRazG94mIXabE7g5x0g6dzdBqdK9p/RJ1y+0EhV4K2jV/k4g5e
         4ndQ==
X-Gm-Message-State: AB4q+uEs09eWbNZEzKCKrOmdD782yh9PnC3ljcgTHQRyfA5zv4fZAHOH
	egkst/OjiiaFr0IVMC+kRMFoZoz7wpY234zKEMP/UchFGzAOgMR31ksddRuuNA==
X-Gm-Gg: AZFdTZe+47LjblkZ9xSUVhd/940kCzOreo43+WeOIhEqVU14o0AdZPQjcJ0fFPdXs89
	MeWDnfR88G1yjiLuW7t9OrbeXMFE6gzEWQPufWgL7lJufoGb7iVXQgs+7Zy/Ii7KccxOhoUE5Oi
	UVsYNujZ0pyf2evS1VZdfJrGG7RCdTOuDxt+XwMFbKb4E+8eLw4HSG8lR1G2P6soCny5YI2naRt
	UK++w01unRlzF9oWbnb6UnD2T9QUgYr6AzwamtzsE3tQvInWaEpW2tt2mVofkB/rqY4Ir7EuVwE
	AAsNHQuBBh40Sfp+0cQVGAulBxxXUv3atkvCmbRxgm1T0oGmCUjA0I/FH8LT2aDBauC1i1ST5p1
	6IkjvnpMKbVvddPwWuS+wtzhUAFQrooi2rwafy11mlnctwGfnMSmX+V+E8l7BgJuVT7XDMK4av0
	PITMISC2sI5bWCZ+yL8RPnsn9g4fkkK2Dc/uJz1RxldYdk+n8Ro41Y9Cj64iYpn3I9k6SxPTR44
	/Ia5OEbz9K0sHVZDqFMgbSh4Lgwdsyv3Mp1R2JBz5WUNTgMd/uBZe/bhUDhedx7MeVhl1tlsLNB
	BkgT94M=
X-Received: by 2002:a05:7300:d70b:b0:38a:6aa7:1523 with SMTP id 5a478bee46e88-38b278d06afmr45453875eec.8.1798740034162;
        Thu, 31 Dec 2026 10:00:34 -0800 (PST)
Received: from [172.17.0.2] ([20.169.76.219])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm55215499eec.18.2026.12.31.10.00.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:00:33 -0800 (PST)
Message-ID: <6b369841.cbe9c138.3556e0.e7ff@mx.google.com>
Date: Thu, 31 Dec 2026 10:00:33 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5939437580016643822=="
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
To: linux-bluetooth@vger.kernel.org, rolandschober1968@gmail.com
Subject: RE: pa-tester for the periodic advertising sockets
In-Reply-To: <20261231103839.1924720-2-rolandschober1968@gmail.com>
References: <20261231103839.1924720-2-rolandschober1968@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5939437580016643822==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1257776/

---Test result---

Test Summary:
CheckPatch                    PASS      12.50 seconds
GitLint                       PASS      2.39 seconds
BuildEll                      PASS      18.07 seconds
BluezMake                     PASS      285.26 seconds
MakeCheck                     PASS      14.15 seconds
MakeDistcheck                 PASS      138.40 seconds
CheckValgrind                 PASS      348.55 seconds
CheckSmatch                   WARNING   277.03 seconds
bluezmakeextell               PASS      96.45 seconds
TestFunctional                FAIL      1783.71 seconds
IncrementalBuild              PASS      611.69 seconds
ScanBuild                     PASS      1092.50 seconds

Details
##############################
Test: CheckSmatch - WARNING
Desc: Run smatch tool with source
Output:
emulator/btdev.c: note: in included file:./monitor/bt.h:3048:52: warning: array of flexible structuresemulator/btdev.c: note: in included file:./monitor/bt.h:3048:52: warning: array of flexible structuresemulator/btdev.c: note: in included file:./monitor/bt.h:3048:52: warning: array of flexible structuresemulator/btdev.c: note: in included file:./monitor/bt.h:3048:52: warning: array of flexible structuresemulator/btdev.c: note: in included file:./monitor/bt.h:3048:52: warning: array of flexible structuresemulator/btdev.c: note: in included file:./monitor/bt.h:3048:52: warning: array of flexible structures
##############################
Test: TestFunctional - FAIL
Desc: Run test-functional
Output:
FAIL functional.test_bap::test_bass_past_earbuds_transport_acquire[hosts20-vm3]: AssertionError: Failed to acquire: org.bluez.Error.Failed


https://github.com/bluez/bluez/pull/3124

---
Regards,
Linux Bluetooth


--===============5939437580016643822==--
