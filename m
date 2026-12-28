Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798489362;
	b=uZsa3mPoPFRlRGFWJ6WnwbHHnBuagJAXMpKwPyMrvo1Erewy2iCEj3AerJKTU2JAOQlE
	 Jhy2vucfLxYv68tixPm3FicK1xvLZKRIKlf/VcBx4NFu1RIl6Xlia5G4PpEzc6Yjux7m9
	 qr1lInfl449dTXJ823DF2iUrrcHqvCoxQ13QvgDqSw4j0FGbf9wqBjARTa7xfWo92ypzk
	 h6K+fF2UFxWsUhL8amTSRvhTik19Vu5LQX6LaeGB/PL9bMmmYts3MJvWUlCKIX6lkxO5d
	 S72x7NXE4WRH6A1p27uNKvxbqkg5NWslPSUhzIYkmxuGHTKs4SpsCE4n+RPydDQdlBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798489362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=xgVNPODH+Y/9LR1LLK6XTOTkhyDg63N2H8sMUiC6VyE=;
	b=IO/4+jxLgQl7HXYCVMunaQhnVVpfsUM0KcdCeZliKf7pVRW+Q8VTjtFEr8+2X/+OfjYZ
	 mGNGCHt9afY/iuuwjfWZ0EJXC2LzXvSiw7LFrjgdmiXBUkDqSKlUVcaoVI4rjIKei25nT
	 /B3B3u7sSOuzpolgrBr3CUv6h/rUym61BFXlViqHUMlmjOF2dWoGVBETnkxCM3zIaqtWy
	 bvwLZVpmj4fni/DlfMSdSyd4t+CCze2ohtbkTC6CY7emdFpf3HUOAvdtEYFO7nnCEht2J
	 YSMW35ONCxxUKuOvjump+9FcnG4j2av6rR7NXm1TWKya14+PEafRlPjyCRuhgfhS37g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gQuavk/t";
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26DCA606A31F
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 20:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26DCA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gQuavk/t
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce490455db2so446091a12.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 12:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798489361; x=1799094161; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xgVNPODH+Y/9LR1LLK6XTOTkhyDg63N2H8sMUiC6VyE=;
        b=gQuavk/t8/oOxlMBJPdr1MuMGmQ8RQklqHgxK4a5Nh2WNoqgRQ2L/0yaDAbM4ZaZjA
         bkC7ezytw1v9BITNBQjb0/gjLFAFT9v8TEoo6IWHmbooVK9drMX6Xuli1NaBA9XqF+un
         hpn+t7n417iZsZ3aeJ3zo/a5x5tLq3RDoc3bYcFkAaF795MOxnoRmSRMTJAhQ7uQHkvY
         5qCmNjJB1UPV2sBwDuvHBxSYjOWgd+Igx/9IkA0Lb3TxjwaxgBabpjG1bLdsHLVoHrt8
         SvcJ9IJp+bVFvKym02GiSNFQSpPtLfYy94KEE7OwCSMUKmuLQqSiNDS+UcPa0TmqCMIr
         gTEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798489361; x=1799094161;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xgVNPODH+Y/9LR1LLK6XTOTkhyDg63N2H8sMUiC6VyE=;
        b=UGeR0vdoIKdFUh66zRsoxQJox8mI5PQ4B4DbfKTcQM8Q0x9ncVDg19F7oq5BkfNzfb
         6N+CJ8xqeS8oCTPUnYe9BrmqMbrf5Hs3d9uY2uZmnRtG1VIE4TakD85aUA1wtleEpMT9
         khjps3FvHgTI40bLWict2QQXZfDYBEz8x0g/7J5JMWuerD91rWoNQiYxo2NQCFb1Ur17
         9Z9LuU/VZtElpfFvRTm8klXY04kZubfCMXqt3DsrEsa0hiU4MO/Qw5QSzH3b3ANmqem3
         1F/WABPX0hnqtSp+7SZUsWrbltavMJQNaFxZqIcOBHYP1a+MuS5D8AUph2+x84y1wBmk
         NrDw==
X-Gm-Message-State: AB4q+uHXycRFm6mc06BOXzNIFdk9gNYo4GY9Yh9zdFYjmHRNKyizK0L8
	bJXTXNLaVO8o2rtw06/86UUTW3K87gN76l3WJ6O857xYUNdcno5bM3IvafB4CQ==
X-Gm-Gg: AZFdTZchsI0KvZcs3zaVC2GUPzKIHdq1P2icy36k96z5kvipY2TOj8VKsygG98Y1oG3
	TzPEQLML5wACwVN1Qh+xuJsEUtfXqrIBQnAZ6cVy/l2vxTbYgP2Dg/8V6O9zb60QFNS6stXe/3y
	mx60mzpOwmyNhdPTlP5ymbzf1U39bAitqXQ6oBKsPrf5dtl4rl542axmK+SmVBSsVq9N5/tT5Ac
	URStBKZuCHbfB76rShgPM3FWjcScd+mG755iU5EKbYWtrhmImdpmaWvg+h2cRvbVrmLj9+hbq1m
	kcdAWTNlW32NrUMoNsq8SILPKI8gxM1bbh9mgeyv/kJQPHt+SXmYBHZNflEXyoAroJD7PeTz+Il
	scCzJy21xH45nAu8I1XtAJL/nRPNExmzOHhBY0ZApW0bUx8WXpa/7y4wpxCiXeL+4FZtvY5qRbL
	SEC48ploCiSkkKU0pu/7g/91Wnvzol5l8zrept8iHsfSSnpssyDLnMKrgngB5wBOwAR8Xfnxkd4
	L7vRdFzHwFN6ZYlZuOoI6dg3O/9jR3en7jHPL46Y+gmilg4q04BL7Nk9ed+UvZJLLzAQ88FLbi1
	q6XDM3ABZ5i13Ils7IP8PkSXJ0wRIA==
X-Received: by 2002:a05:6a21:8a8c:b0:40c:440d:49c1 with SMTP id adf61e73a8af0-430dd031fecmr16125760637.11.1798489361347;
        Mon, 28 Dec 2026 12:22:41 -0800 (PST)
Received: from [172.17.0.2] ([4.149.236.230])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce478d45112sm4396703a12.22.2026.12.28.12.22.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 12:22:41 -0800 (PST)
Message-ID: <6b32c511.1750d478.9576b.9a19@mx.google.com>
Date: Mon, 28 Dec 2026 12:22:41 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7602069085963157666=="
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
To: linux-bluetooth@vger.kernel.org, kazem.firouzmandi@gmail.com
Subject: RE: [v2] Bluetooth: hci: Ignore the sync handle on a failed PA transfer
In-Reply-To: <20261228174853.699336-1-kazem.firouzmandi@gmail.com>
References: <20261228174853.699336-1-kazem.firouzmandi@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7602069085963157666==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1255589/

---Test result---

Test Summary:
CheckPatch                    PASS      0.60 seconds
VerifyFixes                   PASS      0.07 seconds
VerifySignedoff               PASS      0.07 seconds
GitLint                       PASS      0.22 seconds
SubjectPrefix                 PASS      0.06 seconds
BuildKernel                   PASS      31.61 seconds
CheckAllWarning               PASS      36.05 seconds
CheckSparse                   WARNING   38.51 seconds
BuildKernel32                 PASS      31.33 seconds
CheckKernelLLVM               PASS      33.70 seconds
TestRunnerSetup               PASS      762.21 seconds
TestRunner_l2cap-tester       PASS      15.44 seconds
TestRunner_iso-tester         PASS      13.20 seconds
TestRunner_bnep-tester        PASS      3.16 seconds
TestRunner_mgmt-tester        PASS      89.03 seconds
TestRunner_rfcomm-tester      PASS      4.48 seconds
TestRunner_sco-tester         PASS      5.57 seconds
TestRunner_ioctl-tester       PASS      4.64 seconds
TestRunner_mesh-tester        PASS      4.48 seconds
TestRunner_smp-tester         PASS      4.36 seconds
TestRunner_userchan-tester    PASS      3.20 seconds
TestRunner_6lowpan-tester     PASS      4.42 seconds
IncrementalBuild              PASS      29.17 seconds

Details
##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1466

---
Regards,
Linux Bluetooth


--===============7602069085963157666==--
