Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324666;
	b=dnlLoNdkKcCamQFVElTAq2wMGnbXEeexIkUDVOIy6yNMsfcwoZLmWs4p+vbiFp1wjC99
	 q4JwHbPCXAIPLYOxfr/8QVlj4NaJ3Fl5lNxOoIjbd3KYTtyqPsl8sVI7rZbEg0gEZYV07
	 HeJHec5Ovu9AEui9sORBP5TdhyZg5ahy/A+NNUO6sbiN0GWGBZNvqIO8ATXqwVCjW0C53
	 ETXdUKRA/BFPSc4ALBbMNlDbAHGP2YeDyqQVBMv+jPpJGr6rL8+yMBGuSoez0iI8kDWES
	 TBa5QGR4K0GwjGuSTsQv7YoqTS+K2PXqBLz5I6oOuyOctn6VKBLEp23MXTSx2z11hFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=4f+QrYrCp5wRDuAqPu8G0cL1usiUYyPrGcqDGSgZCe8=;
	b=I0Rd9wUTBC8gOkd/rFqWC47vjLrZtBUE1yyNCfUiSHGzHOlza5pwCxJrGESpxCUlOW35
	 UHKRNv+B4e9O0NXkokDhZjjLoWlGC03oWLeUceZq7go563hXYMhSB/GlU71bOokJ+0AaL
	 bWfa7XAFi50IAc8AHeLZNSRzZ2J2QI78ZxFV4Z2sSkfDSAD0vPmxx+AK70A2mIjmkzbb8
	 8xNWVKd6C1g+mXti6b0KKdFwgJmF5hKY7GicgANi1wEltNJgLHMhrX9p3D7JjecNbX79s
	 92tsQpjYzB81tYebgEDryCosCw6cTp2qtEy4C+E4yTUjmJNxBZ+89QXSLRqe0G3iJig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZA9q0oqE;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC9C5606A32C
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 08:51:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC9C5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZA9q0oqE
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so450101c88.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 00:51:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324665; x=1797929465; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4f+QrYrCp5wRDuAqPu8G0cL1usiUYyPrGcqDGSgZCe8=;
        b=ZA9q0oqETIFioJpO0vU2ApYx9MCH5RJOLjgFuP9LCcm8fJTqLGVcIRNB1gnQJZBERd
         3XppHKQ3QKH8F0GJpso272jOSpbomVRkdrUrycYaOkwV7tx8eqquzR52bwYRQ0HWTp80
         jmqBlNa9eYAsEkJl2lOxYElfqRh64bs7DWGnkdcUCB0od7JcKCExYnZfsaplwd0Yo8Mk
         TsrUZVDeXywcWKZr/RwGzXLf88Vum4EZwVcNIocRSRMI8bhEtw+u3MIggEgBULI6V6TE
         MZveUMNF+sq7XOqT9cjrR/vtb70qGrYdhQOUBGmVR7cAhxm7HHGQE/2GSOdi0ITw0eq0
         i1mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324665; x=1797929465;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4f+QrYrCp5wRDuAqPu8G0cL1usiUYyPrGcqDGSgZCe8=;
        b=w3IJeS7wEXlQhPXWtnjX+/W14dokBSBCX/1GNK9eh2yCdZHIuxNJZaoVZmW1vDbOqo
         5iwLC9A9oqJzw5rt0YKtw3LC1N7WbRLJBwTBCOCj8QRVh9x4NOoVS4NoMUBLyxrvT8B2
         3w2XakaIyl3xGU/O0B3DcgXkobuhp7k9hjh/5yaHqLF7uE3/2YI5brrqFoagfiGNvko5
         LnGLzcZdoDpjEkd2byXclceYfa066yIO3LMLuyiSOfjnTgVKo5DAGg3F23nZ2Y4TY02Z
         W3Ig+MfWEf37DqHi4KTNhZMC3Ggpqo/FFTeigg/d+mfge/6EAZXgq6Rw5V5nRnXt1NQL
         DnDg==
X-Gm-Message-State: APuU4Z+ysaZQP58VSOwK5eRjFYX5R4gY1ju8Gmmmq52QLRK+vtoEsqnr
	xFJLJ5mfEziNGa0zwzBuXw0mtpReZhelbVGUw3DiIfZZpWeatJojSp3ZN2sYIg==
X-Gm-Gg: AZFdTZe+zER6TcR0rU1fQnyxFFOGc7XEkU5cM5yk4GsnN9nAmB9TtWSr6Z4aqwoSA09
	P7ejbSSXwQTdxbnwQTdakOT93GTI1PMsiCZx2PZDtmKBMFcYkyWepz5kAxSqqJJq4BdBcOG38KH
	vc1lPyKmOoxQXppp8xW8+hdcIWd0bifWfTQOasVYttSx38nhLYQMM9tlCn3rBu/aK7VLvfuBgfj
	VA8VVM8Pfa9J7DZjdqQihUzn8Xe5kImYbNPMqy0iW23/CNhlDo5DkhNriNHzaaAFf1PCcFm4t9W
	hvTdFAzXctRBIcirSIoGZvJqrdnlhjbvCuZsVXrdQNR/lnz8tH91SbQmWQ8K7qerXnV/VyWgLgk
	5pKrGu1AoSS9muWZzTDLatz64ThDVRhYsWBf1StcRF5DyZ28mW9h90i+DLbHK17RAH0iP+u5oXv
	QinjLT+W5AdsJYWwgVwEXbZwWBH4nJr0+81vHiHh9qge/D4Lx6GQjpBgEuIQddnbNgsZ6wwjZ9C
	pE5Ga+BA88oOJIK1eEQvxSC2d052LtHM92BhDG7+hNJH0vt423j4zm3ZxyBZOVFmw==
X-Received: by 2002:a05:7022:b14b:20b0:1b3:8814:8383 with SMTP id a92af1059eb24-1b783bcb13dmr1162858c88.9.1797324664638;
        Tue, 15 Dec 2026 00:51:04 -0800 (PST)
Received: from [172.17.0.2] ([52.190.140.129])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm2783655c88.2.2026.12.15.00.51.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:51:04 -0800 (PST)
Message-ID: <6b20ff78.fa539071.28f66f.a20e@mx.google.com>
Date: Tue, 15 Dec 2026 00:51:04 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5173373096903478764=="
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
Subject: RE: [v5] Bluetooth: dt-bindings: qcom,wcn7850-bt: add WCN7861 fallback
In-Reply-To: <20261215004321.1557673-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261215004321.1557673-1-xiaqinghuan@mail.ustc.edu.cn>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5173373096903478764==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1243626/

---Test result---

Test Summary:
CheckPatch                    PASS      0.53 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       PASS      0.21 seconds
SubjectPrefix                 PASS      0.06 seconds
BuildKernel                   PASS      31.19 seconds
CheckAllWarning               PASS      34.66 seconds
CheckSparse                   PASS      37.39 seconds
BuildKernel32                 PASS      30.95 seconds
CheckKernelLLVM               PASS      33.56 seconds
TestRunnerSetup               PASS      741.99 seconds
TestRunner_l2cap-tester       PASS      15.26 seconds
TestRunner_iso-tester         PASS      19.06 seconds
TestRunner_bnep-tester        PASS      3.12 seconds
TestRunner_mgmt-tester        PASS      88.67 seconds
TestRunner_rfcomm-tester      PASS      4.48 seconds
TestRunner_sco-tester         PASS      5.64 seconds
TestRunner_ioctl-tester       PASS      4.62 seconds
TestRunner_mesh-tester        PASS      4.45 seconds
TestRunner_smp-tester         PASS      4.33 seconds
TestRunner_userchan-tester    PASS      3.20 seconds
TestRunner_6lowpan-tester     PASS      4.38 seconds
IncrementalBuild              PASS      28.79 seconds



https://github.com/bluez/bluetooth-next/pull/1380

---
Regards,
Linux Bluetooth


--===============5173373096903478764==--
