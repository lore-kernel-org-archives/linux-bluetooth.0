Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150748;
	b=UcZPl2sPogpWUAZc6mg4RtH6Y4mfQfIdW+//Z1hPdFXOohW8HmJVyioUv67opV87bN9F
	 5joOuba8v95Ey5FK0QjxjJz8t0q/8XLlHIGkLrDxWX2lT10FmSOw/m4LSi8gNwp4Fe2N2
	 SOxovHur56z8lEFcwzFwXlOHRY2j8g4FJIK49vZdQCYySLUCUq1bToY/8ycAdwRepXoV+
	 XJHK0kbcDo45UiKAS9C6YnkGcT2NuEfoMOvxbCITjkOVco3Kn4tc+/r3c1eKHPWaPRow9
	 P3DH+OstxY/+XmrDll99VMPdYs9wktKA3BZt6hir5me7fvIFF+rrAYSQmhws3TnAoKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=YhGArV2RFp5y+6Dvc5OAg4GpoxgwqjNgu0uSujm2k9E=;
	b=ok0G4IMrNCLxq+2lzUy0GMTq6etQyd/utwa0a5ezF4r4qd6lNawNJsbvmkBOpqrh1Xjo
	 qVaQHGTV9fJOr4FZrtEIg1NhxLUBwFkCVxzu9GB5Wsrm3jI1oizHgtgx5AtshpZRTJIbe
	 iXuS5usR+6dFO0Fmwn6cE+oWhwAaF+9nQpcJmB47RFC6VzOiwWkPV+EQUru17rTRd3O5M
	 wbPrvRwtw0yGturt7Nxkvyt8vdwCg5/oFoa4fbX1wuIwV0pntXu0lMhvA7RbLhIMngidp
	 aSrEhfIzfyEBSWyULXGdAgxC5NoGKjuuP3kLhjZQhdOk6yIdYZdGO5ZQo+indv4R0jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sE7b2i6n;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64463606A31D
	for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 08:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64463606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sE7b2i6n
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so1726597a12.0
        for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 00:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797150748; x=1797755548; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YhGArV2RFp5y+6Dvc5OAg4GpoxgwqjNgu0uSujm2k9E=;
        b=sE7b2i6nxbHPrKoYtxtmdMHmBjaC+uG3tualNc9A9W1N9YhekgCLpPiKr39Ebtd+j5
         GUuxtom02EP6b7PY395saSyDLoFlOqlvkqq042j3JUXULjcdd+2QypfRIdOnok0CGtLF
         dxlN/7oqZecnxVTflqKoO487bF4Cbjoi28DUobuhBfHJ1E7KmvO+HvbBEYyCT+1oE3Te
         6mI+AttylOWMuZNU2L12xqpnnTLG2ZUSrPc5YHBU1x4nYMYX56BVpV7wd0/CoLD46V6k
         2L6mm/2IYT8CjV33tbNkZNg3rrVLXnKVhnMa6zLWe8d2KjoJZwc1AMR+QnUDN88WSM+/
         MhIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797150748; x=1797755548;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YhGArV2RFp5y+6Dvc5OAg4GpoxgwqjNgu0uSujm2k9E=;
        b=0LJUn6G9up1kQ46YTcDX6u4Hj2zo9TX3qzGfxoObEHFgMJhKEUzMlln3EPZWU8DQPk
         FDIS6DDM3x9ZtHs37yn9gQNcG3h9UT3nBu5XqEhv2N+mEFzllozcduRhj5/sY/KpuOfM
         t3Ni/hg6ZuFS2/41LPu+9AcHq4+N0XH2K+WBWOhn83hEn5t7ZXq5QDTTLVwfDWNXlBZL
         5uxeR54/mN6+vg57kYCFRrB5X1fNJGwKHzZV+BGs5eAAC2thmEagzyeJRrvUFFamxivE
         QalzD7tb+IMes9TJOYLj/Ad2GnPiYhDTmhO9/bnDnAtqVr2/BZeuM/mB12UzNc6x9HLj
         6IYA==
X-Gm-Message-State: AB4q+uGfePWRslk38EObF4f4O7ySCkTfdkaOWXbh0ZWLX6wFHM5LT+hc
	++pa2kxUmte7Y4rBGD1ppA5bYj0QOSR0o526QW0e7jjY6YyMCmev0OZMG9jlDg==
X-Gm-Gg: AZFdTZeNzCZ+bUNUL9wLPqVUf6iy6e4EK2JfLH2hfUQdOTw3JMjPt2QWgK0cY+9St+C
	y1X8WvBYraKjLFGDHLhoAYXqJXA1sUnEQ5bg9KQ6L2xCWoTWZhZn+A7MC4baN7cdKAWhuY20Gxs
	uWYTCEJ59W4T4Mu08glpJo4u4f1iw2T2RTFh1QpgRTAPelfTzsTbJgkiXz/t8MC52OTYxf1SkUF
	URgJGFhGW5XUkakPPTZpvfG/+/AZB6LvW2evIOUnULxkYOcMlok86EmXe0HGiXHqzucHxOv/GNs
	ILOJXf56sWQYn8OxjxmqnR++NwyCcplhl3Zo9yvboSIqY5vQhZKvUP2wUNKWKYGfZ0t242o8WMO
	pzgIw5RWQEmBW+w0ysfXZ7/ijl1ApCAOnelDCh5Fn9GDWQ1d3MuK+rtaE5OWWGX0BafP+vrRgEQ
	ACAkyalqzXa3Z+/pZaTz7nH7c96hF/hi7+1A6L6cQ4DmV0Ko6iMy4sO5vb66L8+y0sMaefHss2K
	2fS7aO3jAlCn8msjszP3gOt/Pt7eyU5mbnk4he4QuBhp7GTONQ1yX1tjzX86chfIA/IL/cIkfeK
	HlM5JhK8upuu1wkbUvYD+90wP87ZG2QqRi2Nrg==
X-Received: by 2002:a17:90b:4c4e:b0:3b1:7329:a121 with SMTP id 98e67ed59e1d1-3b8e9fc1419mr2143818a91.12.1797150747705;
        Sun, 13 Dec 2026 00:32:27 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-17.us-west-2.compute.amazonaws.com. [3.42.157.17])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4897a2sm10868320a91.7.2026.12.13.00.32.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 00:32:27 -0800 (PST)
Message-ID: <6b1e581b.1f9d56e2.d5699.9f9c@mx.google.com>
Date: Sun, 13 Dec 2026 00:32:27 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5005211924721937150=="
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
Subject: RE: [v2] Bluetooth: hci_conn: reject duplicate connection handles
In-Reply-To: <20261213024542.5405-1-17868388227@163.com>
References: <20261213024542.5405-1-17868388227@163.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5005211924721937150==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1241567/

---Test result---

Test Summary:
CheckPatch                    PASS      0.39 seconds
VerifyFixes                   PASS      0.04 seconds
VerifySignedoff               PASS      0.04 seconds
GitLint                       PASS      0.15 seconds
SubjectPrefix                 PASS      0.04 seconds
BuildKernel                   PASS      20.86 seconds
CheckAllWarning               PASS      23.65 seconds
CheckSparse                   PASS      24.99 seconds
BuildKernel32                 PASS      21.00 seconds
CheckKernelLLVM               PASS      22.69 seconds
TestRunnerSetup               PASS      488.80 seconds
TestRunner_l2cap-tester       PASS      14.46 seconds
TestRunner_iso-tester         PASS      11.72 seconds
TestRunner_bnep-tester        PASS      3.12 seconds
TestRunner_mgmt-tester        PASS      84.40 seconds
TestRunner_rfcomm-tester      PASS      4.39 seconds
TestRunner_sco-tester         PASS      5.38 seconds
TestRunner_ioctl-tester       PASS      4.46 seconds
TestRunner_mesh-tester        PASS      4.42 seconds
TestRunner_smp-tester         PASS      4.27 seconds
TestRunner_userchan-tester    PASS      3.16 seconds
TestRunner_6lowpan-tester     PASS      4.35 seconds
IncrementalBuild              PASS      19.42 seconds



https://github.com/bluez/bluetooth-next/pull/1364

---
Regards,
Linux Bluetooth


--===============5005211924721937150==--
