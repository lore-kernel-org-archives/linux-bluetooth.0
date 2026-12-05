Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796482382;
	b=nBtEDLI8EzAlia/Wl/5KImux7lbmhddp9Nn1J9PBZvJ4nYDygF/vqFIBKR+VodMdKieJ
	 Gn2W91qMKav945vy+9o4uOI3ImbduRkucwEdIJM/91IiG0//O9zitRrBjtf0fYJA4/ErV
	 eycQ+BKDc76+2G6KdheCqTmCqOactYJtpK6xrsLtGFXI5GDD932XEpPDAzGK9JhxudwWq
	 05XgyNM2LtetZ2fGR8hRzzJHRu0WnKWxfQh4UPEvGxuovH9RjxKYVTMR6Qlv4U4l89hjl
	 f7x2wHLgAp7kXCvEDFmeeQGzsp2sFw8VmrYVivjCKH6FE4K8HhEEf87NjB61yeBlKmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796482382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=Wh2ja3pWQICi0Xs/YymTGq1JO25ZC+KTeKxUNH3PzHw=;
	b=4dcWKgC+cjEdq540cPgslfV6x+oUFYGfzygUu9v+3H09KJcD7wYQXsuWZNx6rKDEuo6o
	 FWeB+WJaSxbKp7GAq/6YIhdG02s70v8eqFmsA3oIaBjTB4PY6XxUGnqahfJ/yAL1Xh72y
	 mISOIVBMfUU1jEzKMqfvkA4jL3mTbvmzD8gVnNkBCpZXWGrTHK6hdnnVTYoOVUZ2Wotzu
	 koCfhgKUGC9AQ+hgDknv17ZS49N5vavKDdSd/d0bZ6HZXa10r9XbvwTIr13c/uCU/o61x
	 Jxj7bM50rk0h9MzJWUHm0mPCtkXogC4mafM3bjWtqQM5Qpv6FvrZT5dAUaVA+SE3ZGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W98HYFZL;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3DA9606A322
	for <linux-bluetooth@vger.kernel.org>; Sat,  5 Dec 2026 14:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3DA9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W98HYFZL
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3866a784546so2626084eec.0
        for <linux-bluetooth@vger.kernel.org>; Sat, 05 Dec 2026 06:53:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796482381; x=1797087181; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Wh2ja3pWQICi0Xs/YymTGq1JO25ZC+KTeKxUNH3PzHw=;
        b=W98HYFZLZK5eo4Uzq1yk3vYcy2CuPs6oy0ZAqSElIZ0vvcq+0QmRY16K/RReY2jl6o
         zaU7/54FV3DErUsJChU3NsZsqq4Nr8rcmsky88K7iN2liqiUQ6Nfkqxk1r/aaHvbdrbm
         DYEQaH+1Gevqy+WVCPXePszcgbTSepZ8ub23yAYrSK6MbyWV040Bp3cz5HsyMXiM5SqJ
         LuDUnerMFeHaq4jlnCaKYGeHL4vCpJkqBaR0b/zIOE0Mu7ahijFwT54fyDd9c7qx9Hgt
         CBOL1xy6KQRjhKUaaKTK/uq7lLSF6QDgNYZhTp4Qx+OrAfAl47WUcmkUdsze2zJVV7GT
         mi3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796482381; x=1797087181;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Wh2ja3pWQICi0Xs/YymTGq1JO25ZC+KTeKxUNH3PzHw=;
        b=W8Hgo35EyTznR0jeRUBWElocK68cGkJt+itaIQRCWGisENNaUe121B4UaGa3Kf4HX7
         R61kt2A0xZFLIHwg19IYULy28fOSdzf9ghUNn8xJjd7vpo8jWvrfRA/mED2bJYiucmcn
         ItFm5O01v4HTUHtltObIVgh5Bfptl3u6ytI8ztDh/MJFxKJy9iJt8+EPp1bBZP7CEK0e
         7v7s1OwZR6Vy2Dl7iaN/M0oDZmC7jeI3DBLcwY9ggusWhzviId9a3hNfTPjZFaQP7gOK
         jRVbgAlNlo6TnfBiF+U6KcD9e0eNmNqexNnptF9fl693QI4aKhMup/la6NOCBjRobLEC
         07dA==
X-Gm-Message-State: AB4q+uHkJc8n5FLMx3zFLweUHUtR7vO30pxtePzohMnieAnW8tNV1mr7
	4wImMekf+4tyZt3jHeHVhNEC5PPGyP3u2EkOJrf25+vC1PV40lbWO68iyuOQ3Q==
X-Gm-Gg: AZFdTZe0avSP9uIEc6SaLbztyRZeqMhPvlFfrZwgFRUt5MRXXfduGXaivm196jHxg2C
	sn6DG5k0MN+edBSm5cntSYOh1hA1348jFN/lscJZMwbzlxpAVIUarwLiV0ohL8NsJXBRzBuc9/b
	lM1MXFracpJ50hWgxyQJ3hhMYnp59rY+5v29zrkCWfLMl1cjel4rS0O3QmIaTcye/rYkastcLcc
	pJJvRRyy+p6HUbd0CkrFsqBpT6qckbhqn+Y6rpb6EY9Ef+Xhu1VBl4y1zDJqCMQITJ3QIoubrri
	OdwZNVbyBsMJ620w4rjw/QEfGGepFif0kq6+qj+lXuioTlCw6t2/UDIDkx2n3BUH1YefxcbQXSE
	N155n8ZonVYNQcZd2N5LeCIuRv2Po6x6ORl6b7vRs6C2NN32hUFss6Lb6Q2UdYIFZ5ErnrjuLQx
	CnjdyeO4kIcvbVS6N1C4MEMx7nx7ZathmJjBepqO5zxoGeOyK3NjWP35JlAOLQ/Y+ZmjsgH8pau
	7viR9rR/YiSCzWn6zPvUR93L5Zr6tUl9dR5ocsbH0BysPgbCG3rHMTtakR0ISB29Q==
X-Received: by 2002:a05:7300:d101:b0:376:19bd:2af9 with SMTP id 5a478bee46e88-38751fc0a37mr5230281eec.5.1796482380802;
        Sat, 05 Dec 2026 06:53:00 -0800 (PST)
Received: from [172.17.0.2] ([172.184.174.120])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm22467745eec.14.2026.12.05.06.53.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:53:00 -0800 (PST)
Message-ID: <6b14254c.f2313814.176077.e19b@mx.google.com>
Date: Sat, 05 Dec 2026 06:53:00 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6768172693432659205=="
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
To: linux-bluetooth@vger.kernel.org, zijun.hu@oss.qualcomm.com
Subject: RE: [bluez,v4] tools/test-runner: Add optional mode parameter to -d
In-Reply-To: <20261204-tr_mode-v4-1-320f800a9063@oss.qualcomm.com>
References: <20261204-tr_mode-v4-1-320f800a9063@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6768172693432659205==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1232669/

---Test result---

Test Summary:
CheckPatch                    PASS      0.36 seconds
GitLint                       FAIL      0.21 seconds
BuildEll                      PASS      20.22 seconds
BluezMake                     PASS      316.81 seconds
MakeCheck                     PASS      14.72 seconds
MakeDistcheck                 PASS      147.20 seconds
CheckValgrind                 PASS      380.08 seconds
CheckSmatch                   PASS      360.44 seconds
bluezmakeextell               PASS      110.40 seconds
TestFunctional                PASS      1309.87 seconds
IncrementalBuild              PASS      333.00 seconds
ScanBuild                     PASS      1205.22 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[bluez,v4] tools/test-runner: Add optional mode parameter to -d

55: B2 Line has trailing whitespace: "--  "


https://github.com/bluez/bluez/pull/2984

---
Regards,
Linux Bluetooth


--===============6768172693432659205==--
