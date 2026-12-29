Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798569523;
	b=0reWs2skP7OyiTrPKwGOUb4aVnpHI0wtV6dMWocD7bRQByCOvwEs/iLRr2OzEEtWbhfJ
	 HyAt0aBpYNmVBJtzehK+Uv4jkt0hqBKTYFSbtvELUaY0ZAO769sISHx7fVNUE3eUkvOk6
	 OqHI5RWC6mhy+R4/2o+MImxedFBH3KLoonJ183g8eNadtJYQ2NyOQO9gJcCGJbnLm8SEb
	 mZjsPEHjTElZXy5AxPIZk2WSss4MlB0/VY3ZEvGE0GICYCPbpPHPVhZ7edDwv2KyaCi5a
	 gIg8JGf8DJ+AR2OpFuxEcS9AzwTbq+CQ0QJtyFmtqvBkMgS101vDY1Vzj0P2WJo0Mjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=nOT3IXAsBkdhBZSzsptjVX+qweYZvy5sD7o0ivN39A8=;
	b=Z9oJgGxv0HUcjK+PDLmuFozqpH5b3o2p7B71NqJNFdHQsJ5S8+1rjMO+IAxkXmBhEgK2
	 YNl8TekXponYlh1vOZfIDaRJJEU/TAMkZupuu+l/AUHYrU9K+zh6p6HbRomId57Wn0/zk
	 iB0B+4Mdq0gpk46DkL6KPgAyRff7fpj3K62neoMHn7uO7PUuwy0LphDA7ayn8TvRIc2Ur
	 MlqB/lG/oKGwkTnhhNOOCWb8XvWxWwoiuD3RtrBYQP7rADttQ47jLecLkHfqn/5JVAX7H
	 QnZgiVPzC2c58yGz+7hrBk51IT3mYHD5l7zktMqrNRcLQZhO0+yrgzl/6CODqw6C6wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tK9c6C5T;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E085606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 18:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E085606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tK9c6C5T
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38ab58f2d41so15408340eec.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 10:38:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569522; x=1799174322; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nOT3IXAsBkdhBZSzsptjVX+qweYZvy5sD7o0ivN39A8=;
        b=tK9c6C5Th2e+mck/1Ww1fxoPhQJRuT+nHk2Jpwd53SHts1I9CkaG5aZxneWyQevPS7
         jc4bY7G6wOwVly5QxKMqoqHL78yTFmcMsSaLtDlx38eaB/yBcoZ5XdOaSN+SCq1cLRaD
         3wvBc5/R5UUjrmLxFvsfHsgkr2lyOLEhobnCNtWsOrSShckTF4D9+GEgd0TQPOc0rhFy
         0w7RDQS8W1vnz0wH+CkHkTyFt9EUlnRGyJlETshSii280yIpY9LBOir5thDrpVYDfyKs
         pu6ur7h+RtyL5KCs2o3ss5oyQmwUG+I0qlqb4qipn/rcahuAYwp0f7AmG8kiBCNHe9+H
         LrfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569522; x=1799174322;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nOT3IXAsBkdhBZSzsptjVX+qweYZvy5sD7o0ivN39A8=;
        b=1iX6LltZlIopUKvaMtc54S8vF6/7EXR1l5dYvH5gUiJdD6Hb3FTr3vfsExUPk/jdhI
         5am6Uwkfmd0s4rlj78EzzhGi8EdbRAOx4H5lcDfCd9w+Sg192Rl4A0qBL52qM/RqUDk1
         1vQQBLxZG9tJr14mD/8zPyuz9uBk15JVlPsQxzlUgfz3IRra77ytDZ6DfUqEPtBiqbra
         79tI60hnIuvdNH7hA6sABKNn/KMFMSThXyez4vDqqsTV5HDzhq/rch4faBuKuLLElgCG
         AqidNne58neChn+9iz64N2Hg48JSP5vv7nWdqGGdWutck9KrRUySjFuOTI/vcjihNTi9
         Cypg==
X-Gm-Message-State: AB4q+uHmbbJZ8SqYgzBu7pZ79tCDl4UQci1hKKXOxffFhsH3UuUUVxVL
	QJmFWnYp88pjsEjgERkkABKEGj3YXm9cmMf9C07TGj8JATpQgY5MmvAnD/gPWA==
X-Gm-Gg: AZFdTZcyXvtNCn3+iPgl06NcmOnyrJFF5c7j2B7BAA7iBxb76htZSHFxrV5ajflp4cY
	6cGFcR4QmRP2s3BJr/8rdn0Fusjx+mMRA1sWrl7AR55L9cwTStdTvJ1x7a4AZwMwiUo7YiJvj+5
	vMwRXVv9DwUTGqm3kCFoVy/WrHkFt9KFqQk2PwUoNwsGJJqpEoaZpUs1LQPBhaPUi7aZqUct9bT
	2oWOVA27qixOnKRJD3XiERTmtxpkQZih5GhqHDg8Vp/8nJSDyHVtZd2iDfhpw7J34czXLYhXYoc
	nKohaomz1eAtBndRFmTxHdmppY7U16j4J5Euey7WHgCEt4G4k+FxFR70ywz5iP1kuvRDszmCrtM
	Aj4kKWrhus/TNklRWVJVddxVNamlviNr1mu1zqZP5bJoaHOgFlRZigV43IZUAqH8uxJp6Blt3u/
	DVkh8rQClcReDZrF5COdWo1L0WR+VMnRoEzaJkGWHOFB/OXPwtila41sxnG3aevEZMM9iKrxeh4
	g8PU6om2FmebJawJrOHiMhxGTFX2xTAdd4POD3w6SjdZoXeVY8KjZzqfSmUxsbQRsEZQ0ODAk61
	nhTenyQ=
X-Received: by 2002:a05:7300:fd13:b0:386:9b9c:ef1b with SMTP id 5a478bee46e88-38b181e8086mr37982014eec.3.1798569522347;
        Tue, 29 Dec 2026 10:38:42 -0800 (PST)
Received: from [172.17.0.2] ([20.168.109.91])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm71944977eec.1.2026.12.29.10.38.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:38:41 -0800 (PST)
Message-ID: <6b33fe31.8c504661.d3385.a2ae@mx.google.com>
Date: Tue, 29 Dec 2026 10:38:41 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7451587347873924738=="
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
To: linux-bluetooth@vger.kernel.org, smorag@akamai.com
Subject: RE: Bluetooth: ISO: drain the accept queue of a closed PA sync socket
In-Reply-To: <20261229-p-24-v1-1-f1e0f48feafb@akamai.com>
References: <20261229-p-24-v1-1-f1e0f48feafb@akamai.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7451587347873924738==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1256134/

---Test result---

Test Summary:
CheckPatch                    PASS      0.60 seconds
VerifyFixes                   PASS      0.09 seconds
VerifySignedoff               PASS      0.09 seconds
GitLint                       FAIL      0.27 seconds
SubjectPrefix                 PASS      0.08 seconds
BuildKernel                   PASS      28.83 seconds
CheckAllWarning               PASS      32.58 seconds
CheckSparse                   PASS      34.24 seconds
BuildKernel32                 PASS      28.47 seconds
CheckKernelLLVM               PASS      28.90 seconds
TestRunnerSetup               PASS      678.58 seconds
TestRunner_iso-tester         PASS      13.91 seconds
IncrementalBuild              PASS      27.07 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
Bluetooth: ISO: drain the accept queue of a closed PA sync socket

37: B2 Line has trailing whitespace: "--  "


https://github.com/bluez/bluetooth-next/pull/1471

---
Regards,
Linux Bluetooth


--===============7451587347873924738==--
