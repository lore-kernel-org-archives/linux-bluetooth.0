Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798664135;
	b=A4XauRnSecoQviRreXcHyTDz24Go1n7OTD7KxpAAdtfnMg5hxR3RDEB/myCnJwVZGquE
	 Uc5TovGOVuWlj8P2QN9m+AiSaLmRtsKEONMUP6ZmaxPYKRC0vbljeqfNAOB28XhdSMZCM
	 yBB6ZGgQoX0xdhQkDovQQDwsjLhpRsnXQTMngQO3g9njqrdEyovk1EWWCMV6jRyZkOb/a
	 IpyqCObTxM/T4oW4XJA2jsaL27SyBZAElEF+Du4p+3rkinpJZbqIurfYZ3vHbLY/8J73i
	 ZfTTuumHoFPN7VzXHBm5zeyVt+n8fpwJPoUf7X/ugnpHkMs5C7b1NjvZRv0sJ3PPpjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798664135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=6dzCyg6CDaGeL7kidWvNKxLXc4LEbVUKXD/Vp7k2AOY=;
	b=KPyloCDApenOH8NpffqVRSGDII0UnsYNqK9hLqyMT+8dWcLzeTLTtsXg6ptt6N8ELW7a
	 gO+I6FHlnHstO3lIg//NHcc7tzI6kVcTj1D+ETPkAyrPPsGvS5l8K0asZ6LLxqkq6DglT
	 0ug7/gMPTmhg2bBacFd7q0xUyo5mTn8dkxR4xMgQXh2Nktow9HYSXGHcDrraXkJLOqBO6
	 XqFZEtiStvGGYDh384zP8nJRCGYSbKrt9GMoGQJh/8f87w/wvnrjcf3zAGZ6UQ7sp/bxf
	 hkHbr5nAF/pcdyWfIaJoCU3GSFAbrhuzj9fj3Yk2iv2bgMWTdAO/hBJSxAQNs3vk+UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jsdLk0M9;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD44606A31F
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 20:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AD44606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jsdLk0M9
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38ab58f2d41so17758381eec.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 12:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798664134; x=1799268934; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6dzCyg6CDaGeL7kidWvNKxLXc4LEbVUKXD/Vp7k2AOY=;
        b=jsdLk0M9oUk/8bbEgQK8X/0EDH9QnmLMrUpNXrd9kNhMY/sI0G0KHASQgYDUJMXlHO
         4ZzePzy3OIyp5sqCB8Xqw1g6Yn9ig1Yn5M8PqaFbLCxsBkXQ7yFZ2qVla0QZHAFXXBuu
         5wqki9ewWAFN2GkuUbN4cy3o+vyLlwY0yR0pf9IHh1We/5XEC5vMZX8bl3VWR7HDnbmZ
         +WfC6Ab0KpawfDPgJiqMGAY9lHv1LCctE47xhoNlunnxhw4Np7D4Fu73qlB3IAqFhS6H
         /RKvj9AVpT9zRa55tc8A6M6t76GO7IWsjygQFqgA/ELmlGmvk8LkiIgThLbiYME2QQk9
         uDkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798664134; x=1799268934;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6dzCyg6CDaGeL7kidWvNKxLXc4LEbVUKXD/Vp7k2AOY=;
        b=z5AGtB7ZlAJ4sqbGWfGLuEpZc3RBi/K/KIJVLLsD1Op1RIdN3PbBA72ItlmgwwHFpV
         n6xYNRH/H3FK2YJizmkH8Q2dbZYuzhepGOo30fc7ihVOf13nII2oRvhoZ0cU7hRJYxfx
         CGxvrbZhZpOsiGw5cMpJfkrUPwOt5TZPiTa5xD+/upWMbGn2NM0WYCmn2rC01s87Ondv
         t5D099UEuPs2Kku4RTsyKQZDAv1n6VLkJ1tmk1JMqmnTVH2j3pNlCZKo0ruelTjB6nEe
         6Nnr2TEUv3n/ksNd89U8sZYrCSOSnvx+wMPlQ9cI2iMa/mzHspGm1S1DtXfBMy3rt0DJ
         e6vg==
X-Gm-Message-State: AB4q+uGZeu1wN7AJ8WQkJOvjrJgcBc+nBCiJPsWHv0uo5A7SiSCsdaJq
	w+57uITQ+a2yfMhq2lm3KvjcS95YyowmeTC5ztp/CTaV++AAPZSmMjp8SuA0Fw==
X-Gm-Gg: AZFdTZdSV3FL5kGfyiGjvTMf5Vj3yJjW7shc598yIZ4N/+ClSGcQSWYaRSpDNqhh946
	uvAq1Zfhouq3sEzk8xi2RqGEZZW0YfZGGz/BHCcRxC2UWF9UJIZ+6bDgdHNmT4Lt0XxMFGyVjAW
	prtL1HpdYK9G8a5bpyUCR7EUnGKK7fsIfHhyNkk52xy/a1Nbonm/s1y6mDF+8BqPk9jJoqLF6hR
	s94YWJopdM8PPYBSY6Rc5I3/FJ9FB6xaLPCcwHPoyrpcEboBSefQoddSlXOH2vBmKTTBLRFj0DE
	IIJlbtcNIbc4LH+o1hugL9Nc9ffPAgisIOpiBmHX7tOIkFTUOrmM/5hzlkW5Sqh/j/Briy6Ayy2
	kJ6Q5L7qtK6AckScWr9d2s5JEK4S5qVBJPDc8UtX0oc0vw+SMBl7M23S3LVnPgXpHCjwtm9sJPI
	aOcmsmkDaUyGzyovRYfOp3LH2InAd2XdVxQl4yJ8qsSu4c4rNncsyinU+tCOq3tEPtLPpit/OUo
	Xl2tr4wRHIOlEaWjbymP7BqK9/9HIqZTVUFY3c0tXscKWpJ3DUo/BJdSGsgBONvHrXYjYEQ9vqN
	2wB639HA
X-Received: by 2002:a05:693c:88d7:10b0:38d:387b:3453 with SMTP id 5a478bee46e88-38d387b372bmr14748429eec.30.1798664134344;
        Wed, 30 Dec 2026 12:55:34 -0800 (PST)
Received: from [172.17.0.2] ([52.159.244.74])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm82074332eec.1.2026.12.30.12.55.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 12:55:33 -0800 (PST)
Message-ID: <6b356fc5.8c504661.d3385.fd87@mx.google.com>
Date: Wed, 30 Dec 2026 12:55:33 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6689090715016074721=="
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
To: linux-bluetooth@vger.kernel.org, mengslwyts@gmail.com
Subject: RE: shared/hog: Read uncached PnP ID before creating UHID device
In-Reply-To: <CAGutVTOCf8Od5H7gi-etr386wt=tYbXz0gjdkMdqZbbU1szeRA@mail.gmail.com>
References: <CAGutVTOCf8Od5H7gi-etr386wt=tYbXz0gjdkMdqZbbU1szeRA@mail.gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6689090715016074721==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: corrupt patch at line 75
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============6689090715016074721==--
