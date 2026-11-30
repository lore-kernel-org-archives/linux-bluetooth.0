Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796013432;
	b=bdUhUpN5xm/3aSkg/pwc/eGh2xYGr9o6bIMkKaWT6lzf+RpCVtgxwA0Vs7D/g51pA7rY
	 jyi79shkca90kZZc1gyK6cuNDE83qqbOwZx2TvSpbHIdaDdwENTdXv5ZfHptmLBZDr+H0
	 AYnjqWp1YYbq0Tdnm5ufjfTfL+zxTTvKui7W9oJd3Ep3Gbt/866ZJ/K7hsNrm+S6Xb1aj
	 ny3RFvNdcvfeAJ/4jBv79Cws60ZcJ/66nEnE0bKG/QgTu8O0qNJDlc/5FZHzHKfH10Jts
	 rMllIkfYKxhMEq5b69JGbqChfw73ij5aePS6C8jqi8J4kz2tssPMdq7nSglP33Ts+fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796013432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=bipKLsswJ9HfRJL5RLvjkrXkPZk1QbxqDx3r9iHGKrY=;
	b=mlh+DpzRRgchfeBaBfTbzQIG5t28+nZDITkisrx+VrhMwo+bAHp3q6AmyRnCy38i03KT
	 DymGBddGvzJNdf655St4XPYuq3yz79tXMdOALXwJsrSQwFU+KaRgcxMpl1kMtL9Y7LGGD
	 Y31PxkgWTkiFNGKk8ZIhbRXifZSTjq4tmOPate9DB5mqVndNtJbamImtr6TASqZb8f559
	 Q1J8gxBRmGVtKG65+DwDVKPZ7dXsXBqnjeCt5hFmusPJ8kGVwCXa088sMmIHjFVKDB3CR
	 kUpWBR1+TQ/hKAI2CdAaqWDAXpF3gtjyhSHTGTA8dXxChB97Uz75XSTj09kQTF3tOGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QPFLQ2fj;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B1B5606A31C
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 04:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B1B5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QPFLQ2fj
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-949680e6d83so928991885a.3
        for <linux-bluetooth@vger.kernel.org>; Sun, 29 Nov 2026 20:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796013431; x=1796618231; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bipKLsswJ9HfRJL5RLvjkrXkPZk1QbxqDx3r9iHGKrY=;
        b=QPFLQ2fjyou1a91RojuXf2Bx8BHJI2JM7kESzGbulVTaQa2rK9YBiXv7vQJTDuZR/0
         6rfnq2kaMBniIdCmCzvg0Xjuo7Qj2bu5wS43ayYquMkpFz8Z6xO/AayTy3EEwEEDKWCP
         Yx5szN5W8gfJ7J8FgHZb5LRzjun9TDqIRBqqDG9C8IsmxZCwbNKWt5yHPEhsE6uWwzH1
         5OH9JcJfXpx8AL/HRXMo+6ECa4m+RmfdRydcyV+REbjdTXd7iYBi4fFEqedhzmnmDqLX
         kZGkM7uTxK55g3J2pOhAnPTKyXevrkSPT1L077FYLNfbtsfEbLkMWOEm1TMDEEDQuAta
         SNdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796013431; x=1796618231;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bipKLsswJ9HfRJL5RLvjkrXkPZk1QbxqDx3r9iHGKrY=;
        b=DIT3XSpJZPFRF86hrwmX0PC4/EA8ExzsbOYIay2cl3Jd4ZgUMIXHlVujO8BmRjajM5
         eUJahl6HTGzY4BwjqspZiPVhuSY7+mJvIB1RPJ99++CBAA3D/rbziYaQtzlVwE9PmGOb
         UMFk78uFpfvpNQJg6qVptCOX9x5e388ntHtqkQN3e6eLkIT9niUB1iwOEPdxs3MGgGI9
         rsXCCohbxB4IfFiABYjtNYWl4kOwUkjB9zJ/oGvfX89yUjdqm3S24l5V61tlKRMnRBGB
         Vz6sDu6tDg524tzfWqLHH8EK3rK8u3Pa7XpcEnu9+lA0EZ0QTVqGlKhTWtalhXuY6XB7
         Fg0w==
X-Gm-Message-State: APuU4Z9Edqmd6xLgW2beP59YxTFQdMx9yELhoy496MGPr+73yj08wSai
	vWQFJzXGBBaUal42eLN6T38hm4lMt4c4ifa9q5r4DBPff2e+lsP0eJLMsi8Ekg==
X-Gm-Gg: AZFdTZdwM9qCLzDudZ+lDFCJ6sHiBqwF2Fkslast3nvId1i+hHwwSNKvmVMlw0RlalL
	DNl4TA09e66VnQGN99zIdO1CRrUwvzdGTMWoMl+x3ROo35MxiPi0QHnKBEcUhBCwa3acuwYYP6w
	5M4sGlawAhJu828r4TwCWa+6UcyiXCKsrqgrjyX3qrzhXjntESj30gbkgFvVK1eAIhu76qiM8F8
	1PvdnIQr5ykUQOEeq2rKfl3/zWfRKMf9rMe0di9pgmzrR78K8KRte89pVuiWNaXGwtlsdoCvSMZ
	L+6Imfi8HkIU4vhhjnyNZxWX9x7lMc2dXvfw89Dj8QlYYeARYsqfedoTaFQQ+GMR0qrGCCtkheS
	AKCJJG6Z8f+9CBEbpmuCOqmPQN3/vY8MXJi3Pa0/xROII05GYrWj9jYsU92EPXi+HyqTaCfNmqz
	e9EvFLFgi5tU3WFRebnwXoyI3GHhebQw6Ba28xdCD0/k6iYnhPOBKQHT7F+HH+sORaMxonzYR8g
	CcNn9LLeH51DczCANCkyYaUtvL1N3PC0Xh6H49D5l32cusorRMbj4VgqStVP7hSx8JGJD1gSRbv
	I2rjdmw=
X-Received: by 2002:a05:620a:4495:b0:944:dbd:8253 with SMTP id af79cd13be357-949baa03d05mr5700060685a.59.1796013431504;
        Sun, 29 Nov 2026 20:37:11 -0800 (PST)
Received: from [172.17.0.2] ([48.214.54.58])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb424fa6sm2418526685a.40.2026.11.29.20.37.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:37:11 -0800 (PST)
Message-ID: <6b0cfd77.2ba6c529.114857.ea74@mx.google.com>
Date: Sun, 29 Nov 2026 20:37:11 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6567655354370420807=="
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
To: linux-bluetooth@vger.kernel.org, junzheyu1@gmail.com
Subject: RE: [6.1.y,v2] Bluetooth: hci_core: lookup hci_conn on RX path on protocol side
In-Reply-To: <20261130041916.132-3-junzheyu1@gmail.com>
References: <20261130041916.132-3-junzheyu1@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6567655354370420807==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: patch failed: include/net/bluetooth/hci_core.h:824
error: include/net/bluetooth/hci_core.h: patch does not apply
error: patch failed: net/bluetooth/hci_core.c:3802
error: net/bluetooth/hci_core.c: patch does not apply
error: patch failed: net/bluetooth/l2cap_core.c:7908
error: net/bluetooth/l2cap_core.c: patch does not apply
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============6567655354370420807==--
