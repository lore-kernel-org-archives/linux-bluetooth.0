Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406175;
	b=Rm7qAND5VAWCoQ/ZD3arAVv5vwSEn6jxvfFMQwDIHJs8qmITQqgzbxU1Y+0m4e4mfvZq
	 mEA9WBocPWK+w+DofH7bextx+2VzwV6UkCT+6niSLIn4W7N/L+PY6U32ofuxQO94Fohp6
	 UTBeZgZMt+DueU8139rbYdQa08Q7ad0f0opsYCHSkZ0bxLmDAj/4CXJSoOWWBa+DRQQAd
	 zejfbPmg3LE4P6KBKlJ8KDKRiOBFMUegeocbGGuen3fifGGSii2sa4y3iEf5Y8EUQq6Ao
	 jjf4QMZ5t1X+ztJr4lPoA2AZ9mhiBjNjWruDLj2Q/aReHYaIJ9uercVNEw4hwoxXJHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=M9nmBAclA/p+cocd4UNRcXKWhcQcZVNkMmOaiI19KZs=;
	b=b9u0B2YV8XEfEFh8nCogpP0apFk4MuwbdvTpS6QnoWgTl7CPNGESGISmEIL5OUd7YHmm
	 v99v0/e1IfCYPc+Ra1Xi26k8gyFbVTbGJXdzxyHBmvKyqDlP9I0DJJipBb91sJydO/VBC
	 aXBo9j2wbK4hrSoOMuptHfYyd7FBBiZxTQa8A6srwqPU3xEuw4cDYK4fd6WDo6idNTHKB
	 Yhk4i7BEqgyk27eoc9gZAXGmKNpEF7kJtgYuXKeGwFZcCkHqEXxoWAngSl+2T4tvcQDSz
	 wSN62zSy2VBIsBzg0mxvYlfy+aHi4HERA9FH1YyqcFaMttZNyQ06Y88YrmaffALPYHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HOPBQxSX;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B20606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:29:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1B20606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HOPBQxSX
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-9497a167a6aso225721985a.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 23:29:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797406174; x=1798010974; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=M9nmBAclA/p+cocd4UNRcXKWhcQcZVNkMmOaiI19KZs=;
        b=HOPBQxSX6MHK2RYhZNjm4ZeXyLBzbF6Y0UmpX2A6lb62Yz3l7ETyqKxt9LO9qIVNSM
         v8Cb7QytIydrBVW7h5EQ2AatZglsUnAOru1DOyDyEVu92P1GxlXRopFYEYREX+JaWtNc
         uYFKDpVWT1k3KQsFAEzkxv+G3h/3Tg1WQjPBBOK0Uns95v/7MTz45flSQY3NSdOu3Lvj
         To8/URDxHbuZ6q4IGJdS6uQLcH+SRnr9myY2TI3yxElw1xVpy38PbozhsUTOboFpNZ5x
         Dhx4xj0dRLCRAWNXxetEVft2QMVX0qsOtwVfaAjAhHTD6T2Joz7L1ZFt5Ry9Ta6KRuiW
         2QWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797406174; x=1798010974;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M9nmBAclA/p+cocd4UNRcXKWhcQcZVNkMmOaiI19KZs=;
        b=1ThLxXj3n2NKVv3adsen3xMTyfPuRIC17h8RESVrxvze8GvoY3F6eZX4AnzD9ypVQV
         bFNvphhKOty1p1bh5cXNj8k99T5P776XzpTUTVYOYNatj4BuTo7e7UrZjaDUjopf9QRb
         Q+F8pU50QancrEFcLrodqaeuehY+peuct7FUJxxhHJ8shw7p5DfRvWCEi+CThnhO3Wgt
         kjUDZ19RHOXvFNjaGy3dhFhBKA7jHpNMapKV47RNcvq4DduVPvNRMMeS1PWBxmVQrfVm
         wYZ5bw0TUSUT02wl8xnzRwanvJtabfjOhXg+pqJYh0/xiSo+kOJiHO1XIYC1aLaqsb95
         5cwQ==
X-Gm-Message-State: AB4q+uEOAPBcigmvbSrb8fTUwTs/ZM6Sjr+nc7q31HaQfPAGmjOsm2+M
	7fsZ/NkC+fRjIuLw5rTVWTHlGV29xhyPe72fV4Btwtf5aSYXrihXUVGdUW223A==
X-Gm-Gg: AZFdTZeqjRAXxHnhuXUf7jo4uvTbWPlEgd12w/5dqbosbEBUBwf0aavce7N/YTg9tdf
	2xb1SHXAwyfEkneoBuZ8yntBA92LYH1LHBt1xbQQV8blA4vYJnnjJcwt7bKd0HjwAnLRizhiO1U
	AQpuAph2jD+HJ20OVmRWBnRj4Xm56BeQe3QbbD1mjNdEOUJ7SxIGOfzukeXphfb093QPOb591z4
	oHvHmylaDKYX/gtD0J3gjP/vnNp5OuXcUvJoeh0Hjj6CJqf81NwKP6rVNbRqD72zNgTEZ90crY2
	OK4bMlUClq5rVdGMCDQ79k7euIbMg/wg9GCP8QgnmkFrDcJMCqxGAeRt6AiS09FhfLwWQXtVKpX
	GI/mpU+nxZVc27OXWmg79a2em7II1inA+TIrQhCQCBFuOyAwhpdHLw/wDPX6dystWgQ7hD0x4Mj
	3/errgAi4fcOQn4cjGN3KnIrcvlYoOADFhTDF22GxPcjZkBJt0VrU6FN5LC8UgFD3/OndCN7DG/
	8JTZFjzv9tCqZ19cLqyDdnyXNLlML0+2fDD5gTHEMmItAl56xqIQRmSYxhLMfociqHHJRdVY0Xk
	SwC6Gi01
X-Received: by 2002:a05:620a:390e:b0:94a:ac6:8f1b with SMTP id af79cd13be357-94d834cc29amr193583685a.16.1797406173542;
        Tue, 15 Dec 2026 23:29:33 -0800 (PST)
Received: from [172.17.0.2] ([48.217.155.20])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df7249asm125686685a.11.2026.12.15.23.29.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:29:33 -0800 (PST)
Message-ID: <6b223ddd.757e2132.7e91d.e8b7@mx.google.com>
Date: Tue, 15 Dec 2026 23:29:33 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0770301563459086173=="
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
To: linux-bluetooth@vger.kernel.org, seb.witt@googlemail.com
Subject: RE: Read the PnP ID before creating the uHID device
In-Reply-To: <20261130192521.246374-2-seb.witt@googlemail.com>
References: <20261130192521.246374-2-seb.witt@googlemail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0770301563459086173==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       Read the PnP ID before creating the uHID device
   Pull Request: https://github.com/bluez/bluez/pull/2951
   Created:      2026-11-30 22:56:28+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============0770301563459086173==--
