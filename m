Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797705075;
	b=LwsvJOONLFjRkrutmQh5YUS08g1rQ+HkRh3ZqhGTV48WFepHZp5FEoRjL5YQRHkkYPj4
	 ElXkwxiggYeLuctffIhYgkcZ3WtqW70RVO1tD8T7wzI1gKWYP3PSsnM5xpkwx1GcPnbhP
	 oloaV+VJyk6l3HfI16nherMSGbV4G0Zs34WFV4OlTCVdnEh2iTp0m6gHFbzCAldIrE/0N
	 G/Cq2GcjQA60l8vzzpS61PRXuI7smsQIwtTRuRrpf0qdyRze4bekgC37N4FA+NqGVxQXK
	 hw/o1IWcHDaYGgJ5mQrkhqLqWj5+8Q37yjWsSZmA/UYQb0v+rw23ASr0ONafKl4IupQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797705075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=LekZgxsdhpwTRZZ7G8fRcLzdrOk8OnzL592az1MbkJg=;
	b=s8GmCCHmbl7RDLi7DDIKuegiFVITsDMbbtsvfSUro8fXAsm2ytD+XJa1Erbd7I+7VuvS
	 qDKMtILd79afiwikGcP8aRxzp0us/me7YiiI6ebX4Vdb0HhRrwpdGxPOn+kGd2uNcKxgk
	 TJo1x949GsBKK/WL91Zw4spYujPlIraujSlslbpp6qqglI/9HParDHr5kJ4f43UY9xdTQ
	 63cfz9q9WtHx7IQF5hwmluus4LtDbHhJFXCMz77Yy8p8Edi7w5xJ9p5XBFH8iCweDm+wC
	 FgRgBAdq5YcBX1mj1iXlkkyyEszRvKsOAFY1FBTVEQfHD9xLQFI9zayknzUOLrfkpog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0PkKALD;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E348E606A32F
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 18:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E348E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0PkKALD
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5602618c178so32354481cf.1
        for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 10:31:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797705074; x=1798309874; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LekZgxsdhpwTRZZ7G8fRcLzdrOk8OnzL592az1MbkJg=;
        b=K0PkKALDQhkgR0aJiJ8XDSuBwO1RXNSggQuLRmMn4ScAKorcTVVP6heOzYUuNhLlez
         mcm2Qvlk5mdZS5h3NanxPMBcbhFmwitnY2qFwYStjhclc7jORvqHZR0Di96NxYyyc1ed
         6jj5Nw7XxETIhGqoAlUilBd3+UOO7zntTJ7mscZNG4ZqfPZJ4lJAE2j5Lqb9mdfOmYqK
         k8Jix3QoW5rm3OsaCnRtv0SJHuIk89CxP71ScGcAhH3AuPE0zJZvliq362CPSTTiTWFk
         0L1iMjc2Y92E2+2alfj51l7/zIgS6jzmKCeb52BRNOPJyOfRugIiu6/3DPbv8kgPCfWF
         TeCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797705074; x=1798309874;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LekZgxsdhpwTRZZ7G8fRcLzdrOk8OnzL592az1MbkJg=;
        b=oKSYlyuwWuyV5tNg+5prz0XJUgqkuJqd1pEXjWmSkXi8wgQn9lTjEfGt1akYSDyOb7
         IeNxUVxxALfXHuHIaIc8uN9LrMkOoZpoDr+LlPFfhfCXSHxX4onqEPZAo49L0j+ztfhJ
         rqKwf8BtZm9M5paajFa4kssWsCCuw8ay9VGTZDJd7LnoFo+s0vn8ATa8zjHrWxvzC46E
         Skpr6eHaKoNrN5d6KtsuJJIZludHgctZ+AFUL/xuyCi2eF9l+0PDh6SlEDoh6XRjdvT/
         1pbqjnSZcAIAmvU/XfcOVztXJMRQ+oJhWJfDmUV7MdUiYIDlYMLykR7eJ+7H1kvU37Y9
         Q3nA==
X-Gm-Message-State: AB4q+uEBB17ZW4QFgwgnK1qUo3OYAh/J/S6ksJN+5mbzc72HFggFQMEm
	w2jd+J2/96EpkokKgd5KPA9DpfO7yP8k8TPD6a3/Zd2AQraCuaSu9I2TZu0ueMFo
X-Gm-Gg: AZFdTZdrtdr788KDIw81yATk0HadzbtKXB+Pdh37URoXgyDXAP3LfRoZ8QWyO9pL/to
	uySDoT0/4IYsArDw0tay8wq2k2H4YMzvz+xgj42qybcl1SH/ugyarQEbK4A3OugzqNAgLwhRvm7
	Wc+IYinTBGomZ9hQjQcNbBka69TxdoHbUvSdEkrpE1JBbH9meksootzSKBr4n/mEbQxsPnv8+KJ
	oLmicukF6Nnu3NY3t+AZjvAw52YH7B+MdXk4iD6/BCDIJUFG178qHW0oI2F79kYWbu1QGH3xVQC
	0788r48S53MykEq9br3xjUJ/izeMwzVYfvIqOhFrgvi9xL0X/IDg2ORsV2v5bsOrLZhIdjxf4F5
	JXJyOh/VpSexhyM09Jb98eNvZrgDhDVHKCfItCnBE47SnYcXtnI833lQ64WFXKHWQeVersf8eSZ
	ffw8DRuAh0ol6+ypDznidDVMY2zogDcWIeIf6oHmmaMQjDVBONAzWYbylkPgswQA/jBdJJxeBUr
	y9XrABI3ciGjsFSoc0PA7QRgCEI4oIxIeCkvqTls3YzYJwRHYDQIL9Jyl1xGHwnPG3e7ewSRcE8
	n9hTkqZ4muA=
X-Received: by 2002:a05:622a:314:b0:55e:af3a:ff5f with SMTP id d75a77b69052e-5606a48241dmr41635211cf.5.1797705073742;
        Sat, 19 Dec 2026 10:31:13 -0800 (PST)
Received: from [172.17.0.2] ([172.203.245.135])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a42bb6csm21153691cf.0.2026.12.19.10.31.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:31:13 -0800 (PST)
Message-ID: <6b26cd71.e9a23c7b.185541.7d42@mx.google.com>
Date: Sat, 19 Dec 2026 10:31:13 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6655948611341771349=="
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
To: linux-bluetooth@vger.kernel.org, zong.carry@gmail.com
Subject: RE: Bluetooth: RFCOMM: free remaining frag_list on rfcomm_dlc_send() error
In-Reply-To: <20261219163925.127485-1-zong.carry@gmail.com>
References: <20261219163925.127485-1-zong.carry@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6655948611341771349==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1248979/

---Test result---

Test Summary:
CheckPatch                    PASS      1.28 seconds
VerifyFixes                   PASS      0.13 seconds
VerifySignedoff               PASS      0.13 seconds
GitLint                       PASS      0.34 seconds
SubjectPrefix                 PASS      0.13 seconds
BuildKernel                   PASS      20.95 seconds
CheckAllWarning               PASS      24.25 seconds
CheckSparse                   PASS      27.79 seconds
BuildKernel32                 PASS      23.26 seconds
CheckKernelLLVM               PASS      29.58 seconds
TestRunnerSetup               PASS      499.82 seconds
TestRunner_rfcomm-tester      PASS      6.92 seconds
IncrementalBuild              PASS      21.26 seconds



https://github.com/bluez/bluetooth-next/pull/1419

---
Regards,
Linux Bluetooth


--===============6655948611341771349==--
