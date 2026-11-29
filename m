Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795953251;
	b=W6mqhQ0GmPHp5mMPdaJamDQ7LHf8bLNjaCFJGZTPH5oLBCYQSruNQx9GmL7iGzCvLr7x
	 mKG0em3mf56mV8H3tUHAQ0AWAJPBWiNDG9m0NRUoVFu7FkajE88JLms+mA+t5kjWjtTVv
	 1wlsnuDpCrQtFJp7I7sfXx5WXfIo9kQuDVpdmw4zMwAMaYkzA9qcuLLxg1uiVN7br3mYO
	 TUN0mLjV7F9fcPhtWCLjl/mq6rSUnpjzMW4VqiDWPkWKlkhEtvU8/nwuISLRTn4+oNGA+
	 E2coEq6Y0EZYwkErKilUEg7ywOi8g1dZr1HDkeMS4DlwiLmn2w0/9AMz3bcUCIcN9Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795953251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=62xs0+RQqzCBgyahmJb3kKH5ZIXhtoYW6v0miNjaUjs=;
	b=5osKihoM15NVMRAMLJ0DYdwAu6GwFYmX7dZ1BCHyqDYzay77Y6OgJuI0r5mKvsmxC6yn
	 Vbpw4zmwXj+rEwwigJJq7H7n7K4PF8rGkmSIsP9IkTZ1iWN00ack3Hz9n0lQpL9C5slyD
	 Gwo/a7dKtljt5ogRWGVVIW34c5uY/ObT4FmESOGJ0HLAX3CxxIpJeHvAQ7Vrf65sWs86+
	 d3Fy8miFtWDzj+rIdABhOylZ8OVKJu1lCjqp8WD0mw1blNCvbDoO+soBxDed3WhyMLpW6
	 b25bkq+EYL2NZf+7ACH1teg5VIEo35bdhtVosL7ZAq1FVHJ60zah8CZqtdN0Z2/ZQtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTdiZbRy;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C58C9606A682
	for <linux-bluetooth@vger.kernel.org>; Sun, 29 Nov 2026 11:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C58C9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTdiZbRy
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-949657a20d7so863223285a.1
        for <linux-bluetooth@vger.kernel.org>; Sun, 29 Nov 2026 03:54:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795953250; x=1796558050; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=62xs0+RQqzCBgyahmJb3kKH5ZIXhtoYW6v0miNjaUjs=;
        b=UTdiZbRy/2QTq1FLX4746MquYMaGkNe2CXlEU0kNayvKwR9DAd8dDSpzlJlIwcvF0q
         H+ItnOb2Y43gUeflPTeA6LDsmdNk7DUSt1LNJJnB3nDrWXagQAnDDqn6+lWhyzo5BFGX
         S2VZyPo0RSF6zztp3DiAdYRGGtn60Yu+4GQaFyHySC5qqwiin7LfJOdjM48x92xpyBtM
         M2+fzUzxuR6N4E2NUR2kHc1/FM2PaPS+Q4h7nxTCcgR+to0cxXD+fkAFA4vGYnq7/FWf
         7yhYSgcRDsnBkIXSkFNJx7xQLVOP+a1xCkhoumEN2ebIlvKguy4n392KrYg31Jqjuc5P
         gdww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795953250; x=1796558050;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=62xs0+RQqzCBgyahmJb3kKH5ZIXhtoYW6v0miNjaUjs=;
        b=A6kZHhqgdF3W9vGzxxEX4hGfD/VYnPWaxBJsKnZESLpALrAIzxU6jX2EvfDjJD6ujb
         t4J+4G3/VcY86J9beWsQFDb3+d6DTFFa+CbGTwNWfP6e0Q/Dl7L8L+XxlSD5jtlt0D5F
         Rv0U66sDHegUKFWxEZITufwEor9ZiKG1i2Q9FDrehxvQZoEBRzd6k1bZhv53fuBi1eva
         DMi0+wL+e5L6mZf3u6a9gh/7hXgEHckmpFpVhsEmoTufU9xkWoTIUHtP8JBS7vumXPCh
         9HrIk/7yNMbpOP0GTQYGR67JOnSBkwEP1TQreyoIxt1ls6jPKanlOwMAAJqPd8S1JiHn
         jGEA==
X-Gm-Message-State: APuU4Z9HMEHDKTLknxWTFNSxqRRWybeAFAuG/slspirorYJCKi/gScKJ
	2Kjfc0Fi0J7Mbp7vGOjlK5KIVWl5AnTUfcmPMAZ8vq8bGJdMOM0eD7n1jFHclA==
X-Gm-Gg: AZFdTZezdiMus880KtthpOFPNNkMMd4WJ8Xqp53Of/KRgueB5UsgsXhNDmP/SgpI3iP
	olvuhZP5ZRxtbamvlTS89nrytn2uZLqrEd6KaMgu3ZMSCcA+/DZsHjf6w7QZT2i0+YkO/jovoFU
	dBp8jgegig2TZgySIFAilJwosIRzQmAtQUS4OkQDN8uUkWjjVKHzU0+ah4DfJ+fXYhuo1OjJ+p3
	b7gWYXt045ZeeolW+IbhL/8xOrvloZdgk6mAJLx9k8s3spX4STcZhzOYfm5YGrfVffYYLkKMnrd
	v1dzCNGGBFDmPqmKQwjXP+qJcB73ilSzbPdbcNcZy8yYHExZ1+hDaupR+wsY9AHiu+Rm6iNnkNl
	a7acd/UyFldca+aunpsmb50hal0zSyNjA5eDRmYCzWpubnk18hAtZGXBJKNmZf6MbHE+6reFlOK
	9+P1XvR3Uy2SSno/HIlZ1akf1ZfRCwegNYuGOWqq5UrKkEw5t8TP92g1BZcBWMcW/fYW88RJyVd
	Kp0He/vy30M942BgVyisqGTTud9/ms+8xw3vVeRVNlYI0YzOXZzNes/0wsy
X-Received: by 2002:a05:620a:1d0b:b0:93f:1dbf:6cfc with SMTP id af79cd13be357-949ba9a0514mr5049697485a.36.1795953249599;
        Sun, 29 Nov 2026 03:54:09 -0800 (PST)
Received: from [172.17.0.2] ([20.42.9.231])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3f5c31sm2292164485a.30.2026.11.29.03.54.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:54:09 -0800 (PST)
Message-ID: <6b0c1261.e20a777d.35bfd2.f297@mx.google.com>
Date: Sun, 29 Nov 2026 03:54:09 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6277400810060792759=="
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
To: linux-bluetooth@vger.kernel.org, frut3k7@gmail.com
Subject: RE: device: Add per-device bearer restrictions
In-Reply-To: <20261129063444.120414-2-frut3k7@gmail.com>
References: <20261129063444.120414-2-frut3k7@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6277400810060792759==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1225529/

---Test result---

Test Summary:
CheckPatch                    PASS      1.15 seconds
GitLint                       PASS      0.33 seconds
BuildEll                      PASS      20.30 seconds
BluezMake                     PASS      320.10 seconds
MakeCheck                     PASS      14.51 seconds
MakeDistcheck                 PASS      147.83 seconds
CheckValgrind                 PASS      355.58 seconds
CheckSmatch                   PASS      317.99 seconds
bluezmakeextell               PASS      101.55 seconds
TestFunctional                FAIL      1355.03 seconds
IncrementalBuild              PASS      320.02 seconds
ScanBuild                     PASS      1211.95 seconds

Details
##############################
Test: TestFunctional - FAIL
Desc: Run test-functional
Output:
FAIL functional.test_bearer::test_bearer_allowed_bearers[hosts14-vm2]: AssertionError: assert 'org.freedesktop.DBus.Error.NoReply' == 'org.bluez.Error.Failed'

      - org.bluez.Error.Failed
      + org.freedesktop.DBus.Error.NoReply
FAIL functional.test_bearer::test_bearer_allowed_bearers_persistence[hosts15-vm2]: TimeoutError: Timeout reached


https://github.com/bluez/bluez/pull/2944

---
Regards,
Linux Bluetooth


--===============6277400810060792759==--
