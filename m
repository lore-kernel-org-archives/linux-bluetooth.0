Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560394;
	b=sgAXhJAAavahSN87LBoEh/5tIqKDWbPHtWfiIIPM5ykTqrI7Ea2PEZyniwUnkRQitI1n
	 5bOYeccFi6jQmpdX0r08FeVR/xyD7OiamuD1McpLJvEX/muzE3k1FLqZ+0v4Sjbnxs8s0
	 Q/Gbl/F+jZec1dM71GJV+MXp+T6bee245Pht0JrCe5bLw8I5mcuhnlNmZr90qhR6P3UBi
	 9EwW0UsT2wfjrcVgaCgQFQ5Kyu/98iV+DXHt4XzQmJdRwnK46yueQdLhVl5Rj0HMD35zk
	 dKTinD8LycmZeuaqwTxwqQTCk1hWc0AWyto78B6eQb1u47xTTnh05zGfVlluQYIzjHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=LRgdnGLCdYBHjZtgf2/wmpcQtp4aw2y7yTF/+e4wF4A=;
	b=lUGMqjTYgC03wlovBFrtGCNBlRdE18BkBA4563JaQv6KCoC3W07WNqh1H8IIwUNwHu3Z
	 q3/NRnTljBPQ3YOU826fn+9GBtqsRTQ01Jn+H4CvQ6YlK0YIN77g6pRCN2Nxnw+gH0BDO
	 JApFb5JU0FlwBABLaMNdJBOFiWeg+vkVX4n1g1jJVlQcBp2Lj4TzMVJm7bEfp6xTyrBb/
	 zn1bdTVeBXYcyF6dzL0aE0htxah5kyGeaFqjSlq9XNPPmedQUKBxHzdL73rJ9hmKyqgoq
	 lfYrre7YXePTV9RhwuzhAfxcpIt1TQMgJoYrfl3gWa3iUYTTrliFGtS+xoAb0PI0RxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VTq/hg7M";
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 303D8606A31D
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 02:19:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 303D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VTq/hg7M
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so639535b3a.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 18:19:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797560393; x=1798165193; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LRgdnGLCdYBHjZtgf2/wmpcQtp4aw2y7yTF/+e4wF4A=;
        b=VTq/hg7MalUamsfiXa38oVjh2fWQxXxAk8xluSkTqZioY3F68zMAduQ1v81KeWigOk
         W4pLsA23nxHk3gBE0f2EqW/w6g5t6lJRHOOxnxqNavsXjeSJmq0YmU2C9it4z9ucJo0S
         5/4PVUGDDkp1SpBWMJFYCIJlSdZAggjiEnJ/x4saa3lPZKjuTZzJKKRNTAh86svosVa7
         I6T0jiUbF2ksirxBRMghhHNX6zZYDPkGyzF8FYgjmFpeP/smx1WPSJa+6AsiNMjW5N+7
         eFMJgRGLA4a1aKo2siN4YrD1f5Lgv09nNTak4siKUWaWXU816LxbaOev6A8/C4/q3hTT
         AsnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797560393; x=1798165193;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LRgdnGLCdYBHjZtgf2/wmpcQtp4aw2y7yTF/+e4wF4A=;
        b=RPySOZt5f3yoaqGflFAZI0dWs/IyVneeK6dLSNk+QpHcl7wmfpQel5K42OECfOlivd
         afW0He8lYaw/1hlhzArEfnTUBzrN+Fdos2HH6tMMWI3JWd3YElkscjQUPXxwBqg2vWOR
         wdlNkAXCD4/iiTqNydHHtVFfMWZjFl1k1BkFC52dNWL4hh5F9Fq5QppkEz9X0WgIp2DQ
         zPast43y/KtY4SCujYQgE1zjXNv74jVUGf4Gu/M3YjxDPL1Qgucs1d+qbS70PSSrGUZt
         2eClUp1c6LPNTYbKBxHN537RR99L7azMiFf5fhx/Ll0nHHXaQDXgSZK1BI6DeEAcZLrP
         3hWQ==
X-Gm-Message-State: AB4q+uHMZQ0ldDDZPQ0IGlfrfWBe5DxMkUW7rFAnhYflH71ToW/MFDNH
	guVn5809yryPTdJ1hNPcH2Sd8bQGJnjyQQPUkprgUpNULGDCKbvjhDdJeb1F3g==
X-Gm-Gg: AZFdTZeKVCBCwubZR7rAR1oVIBWPZ6CfuLWyrE7M9W/GO0HN///vf+/nvWs9LJndUXE
	BzQCux+Wg+AgFYk2s4q7iNX8J26sKK8eitfs3p/pCcshzMyVuNdbCQK1y/D/jTgYUkvocqrtPfq
	2LHAn1hKCD7fAIOcxNAZYgbwlvd1tgblT46e/JdpVB5c7h7NPTVlRkY51EAAAFYeW5w62DC/vm6
	sToKRZel+A/x+enBtPR2kIp43w4FAXdskCgd4vEI3GVD+Z6h1xCXN/iw0AzyBt+7Kng/eA+UrUc
	6fG69H051h4bhV0F+OafwcMMGGZw7zaE3M0/JWN/GzL/kuHZdA9DTCRlmGjOBGJiVmWoa9X1Cue
	atJFVK/a2oFh6fLf0iDeUwqNr0kt5HwpUmqynIJC+AkRj0k8u23YznxGg9GkcdnmtF73oNCVSil
	+6qrZBXwbdfOTw9kUDlmEJOtg+zElqsYy/b0B4tsCtZ+GvNSrytDLpzBdLK+ssnV9mJj1eCYdrc
	A23u/NkBd2UfDBxNvtLMYWDWSWgBfLHcERMZ/BnoXXzw1s4IqSI7IJhS8dveVcyfUqh+7Wq4tmM
	FlHMBwLlHOJjCsy7ClTiddOqMZzAIfunEGV4GuhQ5HnoYI70XfhlridUlw4utQ==
X-Received: by 2002:a17:90b:2d8e:b0:3ac:c005:cf07 with SMTP id 98e67ed59e1d1-3b9701a4e6dmr2981791a91.42.1797560393305;
        Thu, 17 Dec 2026 18:19:53 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-126.us-west-2.compute.amazonaws.com. [3.42.157.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b957a58032sm10961890a91.14.2026.12.17.18.19.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 18:19:52 -0800 (PST)
Message-ID: <6b249848.8d7ea557.551a2.80f0@mx.google.com>
Date: Thu, 17 Dec 2026 18:19:52 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1713210909297312953=="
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
To: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com
Subject: RE: test: functional: Cover stereo LC3, broadcast receiver sets, AVRCP and discovery
In-Reply-To: <20261217182033.965384-2-luiz.dentz@gmail.com>
References: <20261217182033.965384-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1713210909297312953==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1247069/

---Test result---

Test Summary:
CheckPatch                    PASS      1.67 seconds
GitLint                       FAIL      1.47 seconds
BuildEll                      PASS      13.38 seconds
BluezMake                     PASS      203.18 seconds
MakeCheck                     PASS      12.61 seconds
MakeDistcheck                 PASS      102.99 seconds
CheckValgrind                 PASS      248.25 seconds
CheckSmatch                   PASS      185.04 seconds
bluezmakeextell               PASS      66.31 seconds
TestFunctional                PASS      1439.34 seconds
IncrementalBuild              PASS      215.63 seconds
ScanBuild                     PASS      716.85 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[BlueZ,v1,02/10] doc/functional-bap: Document stereo and broadcast receiver tests

1: T1 Title exceeds max length (81>80): "[BlueZ,v1,02/10] doc/functional-bap: Document stereo and broadcast receiver tests"
[BlueZ,v1,07/10] test: functional: add AVRCP playback control during SBC streaming

1: T1 Title exceeds max length (82>80): "[BlueZ,v1,07/10] test: functional: add AVRCP playback control during SBC streaming"


https://github.com/bluez/bluez/pull/3067

---
Regards,
Linux Bluetooth


--===============1713210909297312953==--
