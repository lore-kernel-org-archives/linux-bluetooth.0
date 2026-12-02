Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233679;
	b=HZ1q5Oi1oOPbB5nmA7hHHif3GWX4I0Dv/FtDAPnGfyVjoyQ0IA5G6yW7abZctcZnhJfY
	 13UoI2pVqRMGtnAxkymmhz6gBqF1VZ//62u0+50ydg0/GoXs/CG5vvRETaTWGXChKsSB4
	 qPcRzg/9np9U5LnmhE1MjvQaxTP8iWsobaj/Z8CAg3DJdP4LN5Pz9WW/SpsfIgo0BY5fG
	 aZRVA/ZmpC8Pwvi/WeNtdVbtI0w91QwHoPxy5vCPb6iKMi/eq/j2RreGzMLF8v3HSRsDm
	 +Q1uqursQgTxP5Gu9xhqBp6lTswxiGjf8WrDRXBNe7SqG5NUWzu2m6HE2R4iC+ubkgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=DXwxGXHlwh/ZobeUOPhfgP+EGHUBmfh6icp00vRGjrM=;
	b=JFjzfwHEdSs+ecno+KzWWov6cty7/2KDx0icM11uMmXS5VN8xE2wSNOe0CXfltyS7N2e
	 7MA399NsfrP6bPe+eLEQjRGzQSPqGr1jVnGpME/6JlwbFmwk6jPrRg4Rvvce8wz9TwJEy
	 vd9gmAIhE1m8ocfz5ATv/hMYIgGYe4MbxAdz3VrV7jwZp7FDlX+yvScMHp9PI8GKXlvdp
	 t35y+Y4D22OpfRoFBzr4QfbKuUimrZ+6dNibXyVImYPOEIpt/tMSH1amRheq9aYNoLqQ0
	 ImEHyBl2Q9tXClX1ogWxJx/D57/dY+wqThvgUU/GGi3ayTinm73Z9b3MdoPNTGUCRxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ncqXqKqA;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E0B606A322
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 17:47:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89E0B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ncqXqKqA
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5b93bdc2dso5062122c88.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 09:47:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796233679; x=1796838479; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DXwxGXHlwh/ZobeUOPhfgP+EGHUBmfh6icp00vRGjrM=;
        b=ncqXqKqAAoHkmy7x81ZxCGS5ykjBknvRTpfZEndLiYpt9Y9Zah8UK91BjoHWzS3LoB
         2/Y4x2Jeiidxo6g4YcTCNoKizWreWN6QmWOXbkY186j0oWmTod/ky2ohjKTeOhfqS810
         oG/XHtG5leI8niaQ6kfE7AHK7zua1rZ5jz5sVA1/Vmq9XscA1mEVa6PjQXx+SW/vR+wL
         HLcGZ+YX0exj+BiNdxukf08yMx3iprSJk5LSQ5pte/S6qhZWuIYpuR6EjyG77hocugJL
         v26RYZYYbVcdhxg2fVA2F9xJ2hY1VSsg0dZ5GFR7TxZJid9QxE5kW6AVK/gXiXY8qWSy
         ZF5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233679; x=1796838479;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DXwxGXHlwh/ZobeUOPhfgP+EGHUBmfh6icp00vRGjrM=;
        b=vNC0tjCz5mtwAVZHnRZkp6j8nokRIWYdIW77ow/xCbjSUAJi8ZewqP1hpZfjyureBk
         372yzxeXBBeyxk2/fDgdQRIkaaQClJ3GvUGLljBYCtXCH3xS+FI59gNw4Vn5OTQqJkHB
         5jerEJONYJTzNerhccPjs39cjP1A1za1i+pqzkHqMomf560XBNdZvpvX4NxHt0tFPsMY
         zA+2M8D4DUT7vsda2WAT1Z24h+Hyrkm6OJom+jKLDyZz27eekkazws6m9t7rNlcRMdZw
         o9C+01Gn8BlUI9PPeSY648rX1z85vxr5fkgQFPQXjxfUUn04K04HB8Wa/53h8iFICTSJ
         i00g==
X-Gm-Message-State: APuU4Z/j7niwEu4Xa4p8hJSP/8PfdmAKvspJSym6EjVx2/SLX+/S3Xap
	/XCjWqkDN/6S7KtMn4okNiC32Tn8qzCrU7qxA1PH1aShBv7iBVij33nlcMANzQ==
X-Gm-Gg: AZFdTZcPCXnMpCo1EbdX3R2k6+lbhQg2giS47NY94uHtuYmb6WXPdhc5OV21iahsn73
	L/x6brRCHyLmtYHUdrIUya6Fj8Mq+J1VX5SN7/9SiBBnZiNAIiJquQ3YN96B+9jrHbmFb09Fy9N
	/dJQDO3SXiPq69x15MOEEmqq6yVYphKgfTVlEeqQN9ob9Plo6QwoT2Wbw9Nnn6k7qr6gmlOLwQG
	tkHm5dcRwDAdjMzM2sHZBHxZTPGcdcm3ehB5f3ZPdqa8Idb76r70njCQOGgTLl6r9+dQW89p3rR
	SuEraH1qYWgQPg+jqFJQ6R+V8ZBRizMSMne39ov8bvj2tnX62vWT48j/tK6f24uV4fS3pvwkcIM
	Ir9q30tv+J0duzm0YW8op/Z8O4g9sNQZ8yBlKWtwsjhn2vScY2IguLtGoCMts0lXDCwlgB+pkLA
	BX2fnoDtH1MmRa0GVi1ZG5hfRxQoMJ/lTtVn8iseggD6FAgKkwiGrmQm28y/CAMlmzNWjIraHo5
	gYcWKwmv7zkUW0Wr5SjOj70dk6HdNtfGBu+tZVMjARqTs/GaM199KhW7/YYSQ==
X-Received: by 2002:a05:701b:4281:20b0:14d:c7ae:85dd with SMTP id a92af1059eb24-1b55686523bmr40769313c88.7.1796233678360;
        Wed, 02 Dec 2026 09:47:58 -0800 (PST)
Received: from [172.17.0.2] ([20.169.69.208])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b59d8c0cafsm40566882c88.7.2026.12.02.09.47.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:47:57 -0800 (PST)
Message-ID: <6b1059cd.cf098c9d.21e0be.526d@mx.google.com>
Date: Wed, 02 Dec 2026 09:47:57 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5464439309970481137=="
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
To: linux-bluetooth@vger.kernel.org, simon.mikuda@streamunlimited.com
Subject: RE: [BlueZ,v4,1/2] device: Run reverse service discovery on the bonded bearer
In-Reply-To: <20261201195330.3564672-1-simon.mikuda@streamunlimited.com>
References: <20261201195330.3564672-1-simon.mikuda@streamunlimited.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5464439309970481137==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1228587/

---Test result---

Test Summary:
CheckPatch                    PASS      0.70 seconds
GitLint                       PASS      0.41 seconds
BuildEll                      PASS      13.18 seconds
BluezMake                     PASS      176.20 seconds
CheckSmatch                   WARNING   180.33 seconds
bluezmakeextell               PASS      62.71 seconds
TestFunctional                PASS      878.43 seconds
IncrementalBuild              PASS      188.60 seconds
ScanBuild                     PASS      595.12 seconds

Details
##############################
Test: CheckSmatch - WARNING
Desc: Run smatch tool with source
Output:
src/main.c: note: in included file (through src/device.h):


https://github.com/bluez/bluez/pull/2958

---
Regards,
Linux Bluetooth


--===============5464439309970481137==--
